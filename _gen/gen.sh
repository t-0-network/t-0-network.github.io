#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
OUT_DIR="integration-guidance/api-reference"
TEMPLATE="$SCRIPT_DIR/gen-doc-template.tmpl"
PROTO_DIR="$PROJECT_DIR/proto"

# Convention: proto file path -> md slug
# Strip "tzero/v1/" or "ivms101/v1/" prefix, replace "/" with "_", drop ".proto"
proto_to_slug() {
    local path="$1"
    path="${path#tzero/v1/}"
    path="${path#ivms101/v1/}"
    path="${path//\//_}"
    path="${path%.proto}"
    echo "$path"
}

# Slug of a PAGES entry: its slug field $2, or the slug of its first proto in $1
page_slug() {
    echo "${2:-$(proto_to_slug "${1%% *}")}"
}

# Replicate protoc-gen-doc's anchor filter: "/" -> "_", other special chars -> "-"
anchor_filter() {
    local str="$1"
    str="${str//\//_}"
    echo "$str" | sed 's/[^a-zA-Z0-9_-]/-/g'
}

escape_sed() {
    printf '%s' "$1" | sed 's/[&|\\]/\\&/g'
}

# Pages to generate: "protos|title|weight|subdir|slug|aliases". The last three are optional.
# protos:  one or more proto files, separated by spaces. They share one page.
# subdir:  puts the page in a sub-section of OUT_DIR
# slug:    name of the page, see page_slug
# aliases: old names of the page relative to OUT_DIR, separated by spaces. They redirect to it.
PAGES=(
    "tzero/v1/common/common.proto|Common|339"
    "tzero/v1/common/payment_attribute.proto|Payment Attributes|336"
    "tzero/v1/common/payment_method.proto|Payment Method|338"
    "tzero/v1/common/payment_receipt.proto|Payment Receipt|337"
    "tzero/v1/payment/network.proto|Payment Network|331"
    "tzero/v1/payment/provider.proto|Payment Provider|332"
    "tzero/v1/payment_intent/beneficiary.proto|Payment Intent Beneficiary|333"
    "tzero/v1/payment_intent/network.proto|Payment Intent Network|334"
    "tzero/v1/payment_intent/pay_in_provider.proto|Payment Intent Pay-In Provider|335"
    "ivms101/v1/ivms/ivms101.proto ivms101/v1/ivms/enum.proto|Person|342|travel-rule|person|ivms_ivms101 ivms_enum"
    "ivms101/v1/ivms/payment_purpose.proto|Payment Purpose|343|travel-rule|payment-purpose|ivms_payment_purpose"
    "tzero/v1/manage/kyc_sharing/applicant_requester.proto|Requester|345|end-client-kyb"
    "tzero/v1/manage/kyc_sharing/applicant_provider.proto|Provider|346|end-client-kyb"
    "tzero/v1/manage/kyc_sharing/file.proto|File|347|end-client-kyb"
    "tzero/v1/manage/kyc_sharing/form.proto|Form|348|end-client-kyb"
    "tzero/v1/manage/kyc_sharing/common.proto|Common|349|end-client-kyb"
)

# Protos that have no page on purpose
NOT_DOCUMENTED=(
    "tzero/v1/common/timeout.proto" # one method option, no types
    "tzero/v1/payment/quote.proto"  # QuoteService is not a public API yet
)

# Derive ALL_PROTOS from PAGES (single source of truth)
ALL_PROTOS=()
for page in "${PAGES[@]}"; do
    IFS='|' read -r protos _ <<< "$page"
    for proto in $protos; do
        ALL_PROTOS+=("$proto")
    done
done

# grep that succeeds when nothing matches (exit 1) and still fails on an error (exit 2)
grep_any() {
    grep "$@" || [[ $? -eq 1 ]]
}

# Fail on a proto that is neither in PAGES nor in NOT_DOCUMENTED. Without this check the
# template links the types of such a proto to the scalar page, which has no anchor for them.
check_protos_listed() {
    local listed found unlisted
    listed=$(printf '%s\n' "${ALL_PROTOS[@]}" "${NOT_DOCUMENTED[@]}")
    found=$(cd "$PROTO_DIR" && find tzero ivms101 -name '*.proto' | sort)
    unlisted=$(grep_any -vxF "$listed" <<< "$found")
    if [[ -n "$unlisted" ]]; then
        {
            echo "ERROR: these protos are neither in PAGES nor in NOT_DOCUMENTED (_gen/gen.sh):"
            echo "$unlisted"
        } >&2
        exit 1
    fi
}

# Fail on a link to the scalar page that has no anchor there
check_scalar_links() {
    local docs_dir="$PROJECT_DIR/content/docs/${OUT_DIR}"
    local anchors links broken anchor
    anchors=$(grep_any -oE 'name="[^"]+"' "$docs_dir/scalar.md" | cut -d '"' -f 2)
    links=$(grep_any -rohE 'scalar/#[^)]+' "$docs_dir" | sed 's|^scalar/#||' | sort -u)
    broken=$(grep_any -vxF "$anchors" <<< "$links")
    if [[ -n "$broken" ]]; then
        {
            echo "ERROR: scalar.md has no anchor for these links:"
            for anchor in $broken; do
                grep -rnoF "scalar/#${anchor})" "$docs_dir"
            done
        } >&2
        exit 1
    fi
}

# Print the FILEREF sed script for a page in sub-section $1 ("" for OUT_DIR itself):
# maps anchor(file.Name) -> relative URL of the page for that file, e.g. ../slug/ or ../../slug/
build_fileref_sed() {
    local from_dir="$1"
    local up="../"
    local parts part page protos proto dir slug anchor
    if [[ -n "$from_dir" ]]; then
        IFS='/' read -ra parts <<< "$from_dir"
        for part in "${parts[@]}"; do
            up+="../"
        done
    fi
    for page in "${PAGES[@]}"; do
        IFS='|' read -r protos _ _ dir slug _ <<< "$page"
        slug=$(page_slug "$protos" "$slug")
        for proto in $protos; do
            anchor=$(anchor_filter "$proto") # on its own line, so that a failure stops the script
            echo "s|%%FILEREF:${anchor}%%|${up}${dir:+${dir}/}${slug}/|g"
        done
    done
    # Also resolve scalar marker
    echo "s|%%SCALAR%%|${up}scalar/|g"
}

gen_page() {
    local protos="$1"
    local title="$2"
    local weight="$3"
    local subdir="$4"
    local aliases="$6"
    local slug
    slug=$(page_slug "$protos" "$5")
    local out_file="${slug}.md"
    local out_dir="$PROJECT_DIR/content/docs/${OUT_DIR}${subdir:+/${subdir}}"
    local out_path="${out_dir}/${out_file}"

    echo "Generating ${subdir:+${subdir}/}${out_file} from ${protos}..."
    mkdir -p "$out_dir"

    # Pre-process template: inject the names of the active files
    local tmp_template
    tmp_template=$(mktemp)
    sed "s|%%ACTIVE_FILES%%|${protos}|g" "$TEMPLATE" > "$tmp_template"

    # Run protoc-gen-doc with ALL protos for full type resolution
    protoc \
        --doc_out="$out_dir" \
        --doc_opt="$tmp_template,${out_file}" \
        --proto_path="$PROTO_DIR" \
        "${ALL_PROTOS[@]}"

    rm -f "$tmp_template"

    # Post-process: replace %%WEIGHT%%, %%TITLE%% and %%ALIASES%%.
    # A page without aliases drops the %%ALIASES%% line.
    local escaped_title alias alias_urls="" alias_sed='/^%%ALIASES%%$/d'
    escaped_title=$(escape_sed "$title")
    for alias in $aliases; do
        alias_urls+="${alias_urls:+, }\"/docs/${OUT_DIR}/${alias}/\""
        alias_sed="s|^%%ALIASES%%$|aliases: [${alias_urls}]|"
    done
    sed -i.bak \
        -e "s/%%WEIGHT%%/${weight}/g" \
        -e "s|%%TITLE%%|${escaped_title}|g" \
        -e "$alias_sed" \
        "$out_path"
    rm -f "${out_path}.bak"

    # Post-process: resolve %%FILEREF:xxx%% and %%SCALAR%% markers
    local fileref_sed_script
    fileref_sed_script=$(mktemp)
    build_fileref_sed "$subdir" > "$fileref_sed_script"
    sed -i.bak -f "$fileref_sed_script" "$out_path"
    rm -f "${out_path}.bak" "$fileref_sed_script"

    # Post-process: mark enum values that carry (network_mandatory) = true.
    # protoc-gen-doc does not pass custom options to the template, so read them from the proto.
    local proto value values
    local proto_paths=()
    for proto in $protos; do
        proto_paths+=("$PROTO_DIR/$proto")
    done
    values=$(grep_any -ohE '^[[:space:]]*[A-Z][A-Z0-9_]* = [0-9]+ \[[^]]*\(network_mandatory\) = true' "${proto_paths[@]}" | awk '{print $1}' | sort -u)
    for value in $values; do
        sed -i.bak "s/^| ${value} | \([0-9][0-9]*\) | /| ${value} | \1 | **Network mandatory.** /" "$out_path"
        rm -f "${out_path}.bak"
    done

}

check_protos_listed

# Generate all pages
for page in "${PAGES[@]}"; do
    IFS='|' read -r protos title weight subdir slug aliases <<< "$page"
    gen_page "$protos" "$title" "$weight" "$subdir" "$slug" "$aliases"
done

check_scalar_links

echo "Done. Generated ${#PAGES[@]} pages."
