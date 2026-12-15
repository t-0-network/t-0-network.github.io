# CLAUDE.md

## Project Overview

Hugo-based documentation site for t-0 network. API reference docs are auto-generated from protobuf definitions.

## Doc Generation (`_gen/`)

- `_gen/gen.sh` generates API reference markdown from proto files in `proto/`
- `_gen/gen-doc-template.tmpl` is the Go template used by `protoc-gen-doc`
- Requires `protoc` (latest) and `protoc-gen-doc` (pinned in `go.mod` via `tool` directive)
- **Important**: `protoc-gen-doc` pre-built release binaries are incompatible with protoc v28+. Always build from source with `go install`
- The `PAGES` array in `gen.sh` is the single source of truth for which proto files to document. `ALL_PROTOS` is derived from it.
- A `PAGES` entry is `proto|title|weight|subdir`. The optional `subdir` puts the page in a sub-section of the API reference (e.g. `end-client-kyb`), which needs its own hand-written `_index.md`.
- `NOT_DOCUMENTED` in `gen.sh` lists the protos that get no page, each with the reason in a comment. `gen.sh` stops before it generates if a proto in `proto/tzero` or `proto/ivms101` is in neither `PAGES` nor `NOT_DOCUMENTED`.
- After it generates, `gen.sh` fails if a page links to a `scalar/#…` anchor that `scalar.md` does not have. The template links a type to the scalar page when no file in `PAGES` defines it, so add the file of that type to `PAGES`.
- The sync from `t-0-network/backend` deletes no files here. When backend moves or removes a proto, delete the old copy by hand.
- Backend syncs the pay protos (`proto/tzero/v1/pay`) to `usdt-pay-docs`. Do not add them here.
- `protoc-gen-doc` passes no custom proto options to the template. `gen.sh` reads `(network_mandatory) = true` from the proto source and prefixes the Description cell of those enum rows with **Network mandatory.** The option must sit on the same line as the enum value, or `gen.sh` misses it.
- CI workflow (`.github/workflows/generate.yaml`) auto-generates docs on PRs that touch `proto/` or `content/docs/`

### Cross-file type links

Each proto file becomes its own markdown page. The template resolves type references to determine if a link should be:
- **Local** (`#anchor`) — type is defined in the same proto file
- **Cross-file** (`../other_page/#anchor`) — type is defined in another proto file
- **Scalar** (`../scalar/#anchor`) — built-in protobuf scalar types (int32, string, etc.)

The mechanism uses placeholder markers in the template that get resolved by `gen.sh`:
1. Template uses `%%ACTIVE_FILE%%` to filter — only renders types from the current proto file
2. For each type reference, the template scans all files to find where it's defined
3. Cross-file refs emit `%%FILEREF:<file_anchor>%%` markers, scalar refs emit `%%SCALAR%%`
4. `gen.sh` post-processes with sed to replace markers with relative Hugo URLs (`../slug/`)
5. `gen.sh` builds the FILEREF sed script per page from the same `PAGES` array, mapping `anchor(proto_path)` -> `../slug/`. A page in a sub-section climbs one more level per path part, so it links `../../slug/` and `../../scalar/`, and a target in a sub-section adds `subdir/` before its slug.

## Writing Style

All prose in this repo must follow the stop-slop skill (`.claude/skills/stop-slop/`). Key rules: no adverbs, no passive voice, no filler phrases, no false agency, no three-item lists. Run `/stop-slop` on any new or edited documentation before committing.

## Commands

- Generate docs: `./_gen/gen.sh`
- Run Hugo with the official Docker image, not a locally installed binary. The commands pin Hugo v0.170.1: v0.171.0 removed `.Site.Data`, and the lotusdocs theme still uses it. Keep the same tag in `.github/workflows/hugo.yaml`. The image carries Dart Sass and Go, which the theme and its Hugo module need. The container runs as your user, so you own the files it writes, and it keeps the module cache in `~/.cache/hugo`.
- Create the cache folder once: `mkdir -p ~/.cache/hugo`
- Run Hugo dev server: `docker run --rm -u "$(id -u):$(id -g)" -v "$PWD":/project -v "$HOME/.cache/hugo":/cache -p 127.0.0.1:1313:1313 ghcr.io/gohugoio/hugo:v0.170.1 server --bind 0.0.0.0`
- Build site: `docker run --rm -u "$(id -u):$(id -g)" -v "$PWD":/project -v "$HOME/.cache/hugo":/cache ghcr.io/gohugoio/hugo:v0.170.1 --gc --minify`
- The image is public. If a pull fails with `403 ... incorrect username or password`, Docker sends a stale ghcr.io login: run `docker logout ghcr.io`.
- If a build fails with `permission denied` in `public/`, an older build left read-only files there: delete `public/` and build again.

## Git / deployment

- The `t-0-network` org enforces a branch ruleset on `master`: changes must go through a pull request (1 approving review), no direct pushes, no force-push, no branch deletion. Push a feature branch and open a PR — never push to `master` directly.
- Merging to `master` triggers the GitHub Pages deploy (`.github/workflows/hugo.yaml`).
