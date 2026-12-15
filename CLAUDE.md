# CLAUDE.md

## Project Overview

Hugo-based documentation site for t-0 network. API reference docs are auto-generated from protobuf definitions.

## Doc Generation (`_gen/`)

- `_gen/gen.sh` generates API reference markdown from proto files in `proto/`
- `_gen/gen-doc-template.tmpl` is the Go template used by `protoc-gen-doc`
- Requires `protoc` (latest) and `protoc-gen-doc` (pinned in `go.mod` via `tool` directive)
- **Important**: `protoc-gen-doc` pre-built release binaries are incompatible with protoc v28+. Always build from source with `go install`
- The `PAGES` array in `gen.sh` is the single source of truth for which proto files to document. `ALL_PROTOS` is derived from it.
- A `PAGES` entry is `protos|title|weight|subdir|slug|aliases`. You can leave out the last three.
  - `protos`: one or more proto files, separated by spaces. They share one page.
  - `subdir`: puts the page in a sub-section of the API reference (e.g. `end-client-kyb`), which needs its own hand-written `_index.md`.
  - `slug`: the page name in the URL. Without it, `gen.sh` builds the name from the path of the first proto.
  - `aliases`: old page names relative to the API reference, separated by spaces. Hugo redirects them to the page.
- When you move or rename a page, put its old name in `aliases` and delete the old `.md` file by hand. `layouts/alias.html` replaces Hugo's redirect page, which drops the `#anchor` of the old URL.
- Name a sub-section after its area and a page in it after its root type: `Travel Rule` holds `Person` (`ivms101.Person`) and `Payment Purpose` (`ivms101.PaymentPurpose`). A reader who follows a type link finds the same name in the menu.
- `NOT_DOCUMENTED` in `gen.sh` lists the protos that get no page, each with the reason in a comment. `gen.sh` stops before it generates if a proto in `proto/tzero` or `proto/ivms101` is in neither `PAGES` nor `NOT_DOCUMENTED`.
- After it generates, `gen.sh` fails if a page links to a `scalar/#…` anchor that `scalar.md` does not have. The template links a type to the scalar page when no file in `PAGES` defines it, so add the file of that type to `PAGES`.
- The sync from `t-0-network/backend` deletes no files here. When backend moves or removes a proto, delete the old copy by hand.
- Backend syncs the pay protos (`proto/tzero/v1/pay`) to `usdt-pay-docs`. Do not add them here.
- `protoc-gen-doc` passes no custom proto options to the template. `gen.sh` reads `(network_mandatory) = true` from the proto source and prefixes the Description cell of those enum rows with **Network mandatory.** The option must sit on the same line as the enum value, or `gen.sh` misses it.
- CI workflow (`.github/workflows/generate.yaml`) auto-generates docs on PRs that touch `proto/`, `content/docs/` or `_gen/`

### Page layout

- A page with services shows each service with a `Method | Description` table. A section per method follows in proto order: the method on h3, then its request and its response on h4, each in its own box. The heading shows the type name alone, with `stream ` before it for a streaming side. Below each of them come the message and enum types of the same page that it uses, on h5, depth first in field order. Types of other pages stay links.
- The idempotency level of a method sits next to its name as a tag (`div.api-idempotency`) that links to the Idempotency page. Keep it out of the heading: text there would change the heading id and show up in "On this page".
- The template wraps a method in `div.api-method` and a request or response in `div.api-message`. `assets/docs/scss/custom/components/_api-reference.scss` styles them: a rule above each method, a framed box per message, and muted h5 headings for nested types. lotusdocs has no hook for extra styles, so `_backgrounds.scss`, which already overrides the theme's copy, imports that file.
- A method section prints each type once, so the walk stops on recursive types. A type that several methods use appears in each of them.
- The template puts the legacy type anchor (`<a name="pkg-Type">`) on the first appearance of the type on the page only, so each anchor stays unique. Each copy inside a method also gets `<method anchor>--<type anchor>`, and links inside the method section point to that copy.
- "Other types" lists the types of the page that no method reaches, so their anchors survive. The template skips the heading when no such type exists.
- A page without services lists its messages and enums under "Types", on h3.
- Both lists start with the root types, which no other type of the page uses. The types that a message uses follow it, depth first in field order, so you find an enum below the first message that uses it. Root messages go before root enums. Types that form a cycle have no root and go last.
- Hugo builds a heading id from the heading text. The `stream ` prefix would change that id, so the template sets the id of the plain type name on the first such heading.
- Hugo shows h2 and h3 in the "On this page" panel, so a service page lists its services and methods there.
- Keep each enum row in the shape `| NAME | NUMBER | description |`: the `network_mandatory` sed in `gen.sh` matches it.

### Cross-file type links

Each `PAGES` entry becomes one markdown page. The template resolves type references to determine if a link should be:
- **Local** (`#anchor`) — type is defined in a proto file of the same page
- **Cross-file** (`../other_page/#anchor`) — type is defined in a proto file of another page
- **Scalar** (`../scalar/#anchor`) — built-in protobuf scalar types (int32, string, etc.)

The mechanism uses placeholder markers in the template that get resolved by `gen.sh`:
1. Template uses `%%ACTIVE_FILES%%` to filter — only renders types from the proto files of the current page
2. The template indexes the messages and enums of all files by full name and looks up each type reference there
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
