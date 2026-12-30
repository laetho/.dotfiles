---
name: terraform-module
description: Maintain and patch Mattilsynet Terraform modules and the consumer configs that pin them. Trigger when editing HCL, adding variables or outputs, bumping module/provider versions, writing examples or Terratest fixtures, regenerating module docs, or preparing a release.
---

# Terraform module workbench

House conventions for `Mattilsynet/map-tf-*` modules and the configs in
`map-operations`. The reference module is `~/projects/map-tf-bucket-transfer`;
when a repo disagrees with this skill, the repo wins.

## Where things live

- Modules: `~/projects/map-tf-<name>` — one repo per module.
- Consumers: `~/projects/map-operations` (`map-*` dirs and `terragrunt/envs/*`).
- Release/CI workflows: `Mattilsynet/wf-map-tf-releases` (`@v0`).
- Module sources are pinned `github.com/Mattilsynet/map-tf-<name>?ref=vX.Y.Z`.

## Module index & reporting

- `MODULES.md` (this skill dir) — index of every `map-tf-*` / `wf-map-*` repo,
  with current tag, last push, and notes. Regenerate it with `report.sh`.
- `report.sh` (this skill dir) — read-only one-shot report of version spread,
  availability, and e2e/test coverage across all repos.

```terminal
# regenerate the report (module table, spread, availability, e2e)
bash skills/terraform-module/report.sh Mattilsynet 8.12.0 /tmp/opencode/terraform_report.md
```

`report.sh` uses only `gh api` GET calls (no clone/write). It prints the google
provider pin from `versions.tf`, compares it against the registry latest (default
`8.12.0`), flags modules with a `tests/` dir and any with e2e tests, and lists
`wf-map-*` workflow repos. Update `MODULES.md` from the same output.


## Registry lookups

The `terraform` MCP server is registered read-only (`--toolsets=registry`), so
version and argument claims do not need web scraping:

- Providers: `get_latest_provider_version` → `get_provider_capabilities` → `get_provider_details`
- Modules: `get_latest_module_version` → `search_modules` → `get_module_details`

Treat `latest` as input, not a target. The canonical module pins `google ~> 7.20`,
while the registry latest is 8.x. Crossing a provider major is a migration —
constraints, deprecated arguments, state — not a routine bump.

## Anatomy

```
versions.tf        required_version, required_providers (~>), provider_meta
variables.tf       type + description + nullable defaults + validation blocks
main.tf            locals, moved blocks, count/for_each, resources
outputs.tf         every output described; one()/try() for optional resources
examples/<name>/   main.tf + settings.tf + versions.tf (docs only)
tests/             Terratest Go suite, plan-only
.github/workflows/ reusable CI: terratest, fmt/lint, release_auto
README.md          hand-written sections + terraform-docs injected reference
```

`versions.tf` carries the module identity:

```hcl
terraform {
  required_version = ">= 1.9.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.20"
    }
  }
  provider_meta "google" {
    module_name = "map-tf-<name>/vX.Y.Z"
  }
}
```

`examples/<name>/settings.tf` uses the GCS backend and a fixed region; keep the
impersonation line commented and use `<ME_PROJECT_ID>` placeholders:

```hcl
terraform {
  backend "gcs" {
    bucket = "tf-state-<ME_PROJECT_ID>"
    prefix = "<module>/<example>"
    //impersonate_service_account = "tf-admin-sa@<ME_PROJECT_ID>.iam.gserviceaccount.com"
  }
}

provider "google" {
  region = "europe-north1"
  //impersonate_service_account = "tf-admin-sa@<ME_PROJECT_ID>.iam.gserviceaccount.com"
}
```

## Variables

- Every input needs `type` and `description`.
- Optional inputs default to `null`; use `coalesce()` in `locals` for fallbacks.
- Model structured inputs as `object({...})` with `optional(type, default)`.
- Put input-shape rules in `validation` blocks, with an actionable
  `error_message` that names the variable and the expected form.
- Mark secrets `sensitive = true`; never put them in defaults or examples.

```hcl
variable "source_path" {
  type        = string
  default     = null
  description = "Prefix inside the source bucket, for example \"reports/\"."

  validation {
    condition     = var.source_path == null || var.source_path == "" || can(regex(".*/$", var.source_path))
    error_message = "source_path must be empty or end with a forward slash, for example \"reports/\"."
  }
}
```

## Refactor safety

- Rename or reindex a resource → add a `moved` block. Never leave a rename
  without one.
- `count` → `for_each` → one `moved` per instance.
- Renaming a variable is breaking: Terraform has no variable alias. Add the new
  variable, keep the old one nullable with a deprecation note, `coalesce` them,
  and remove the old one in the next major.
- Never remove an output, widen IAM, or change a default's meaning without a
  major version bump.

```hcl
moved {
  from = google_service_account.transfer
  to   = google_service_account.transfer[0]
}
```

## Testing

The house suite is Terratest, and it is **plan-only**:

```
tests/
├── fixtures/<case>/       # one documented shape per fixture
├── init_plan_test.go      # TestInitAndPlan
├── validation_test.go     # table of {name, varFile, expectedError}
├── e2e_test.go            # TestE2E, gated by RUN_E2E=1
├── const.go               # test project, state bucket, per-fixture prefixes
└── go.mod
```

- `examples/` is documentation only; fixtures are what CI plans.
- Add a validation case by adding `test_vars/invalid_<case>.tfvars` and a
  matching `validationTestCases` entry with the expected error substring.
- `TestE2E` applies real infrastructure and is never in CI. Do not run it.
- If a repo uses native `.tftest.hcl`, prefer `command = plan` or
  `mock_provider`. The default `command = apply` creates billable resources.

### Test Go environment — always current

**Standing rule:** for every module repo terrabench manages, the `tests/` Go
environment must be up to date. Align `tests/go.mod` to the canonical reference
(`map-tf-bucket-transfer/tests`):

| Dependency | Minimum / reference |
| --- | --- |
| `go` directive | `1.26.0` |
| `github.com/gruntwork-io/terratest` | `v0.50.0` |
| `google.golang.org/grpc` | `v1.84.0` |
| `golang.org/x/oauth2` | `v0.37.0` |
| `golang.org/x/crypto` | `v0.58.0` |
| `golang.org/x/net` | `v0.61.0` |
| `github.com/klauspost/compress` | `v1.18.7` |
| `github.com/ulikunitz/xz` | `v0.5.15` |
| `github.com/hashicorp/go-getter/v2` | `v2.2.3` |

(When a module's own tests import the Google SDK directly — e.g. the canonical
does via `cloud.google.com/go/storage` + `google.golang.org/api` — those force
`grpc`/`x/oauth2` high naturally and `go mod tidy` keeps them. When they do NOT
import the SDK — e.g. `map-tf-pubsub`, `map-tf-budget` — `go mod tidy` *prunes*
`grpc`/`x/oauth2` as unused, so you must re-pin them **after** tidy. Push `go-getter/v2`
explicitly too; terratest v0.50.0 imports it via `modules/opa`.)

```terminal
go mod edit -go=1.26.0
go get github.com/gruntwork-io/terratest@v0.50.0
go get github.com/hashicorp/go-getter/v2@v2.2.3 \
       golang.org/x/crypto@v0.58.0 golang.org/x/net@v0.61.0 \
       github.com/klauspost/compress@v1.18.7 github.com/ulikunitz/xz@v0.5.15
go mod tidy   # completes go.mod; keeps graph-required patches, prunes grpc/x/oauth2 (unused)
go get google.golang.org/grpc@v1.84.0 golang.org/x/oauth2@v0.37.0  # re-pin the pruned two
go build ./...
go vet ./...
```

⚠️ Neither step alone is sufficient for a minimal-test module. **`go mod tidy` alone**
reverts `grpc`/`x/oauth2` to low versions (recreating advisories); **skipping tidy**
leaves `go.mod` incomplete so `go vet` fails with "updates to go.mod needed"
(missing transitive requires such as `go-textseg/v15`). The order above — pin →
`tidy` → re-pin `grpc`/`x/oauth2` — is the working sequence. Both `go build ./...`
and `go vet ./...` must exit 0. Never push a `go.mod`/`go.sum` that reverts a
patched pin or that fails `go vet`.

## Documentation and release

Regenerate the injected reference after any variable/output/resource change:

```terminal
terraform-docs markdown table --output-file README.md --output-mode inject .
```

Keep hand-written sections above the generated `## Requirements`, `## Providers`,
`## Modules`, `## Resources`, `## Inputs`, `## Outputs`.

Commits are conventional: `feat:`, `fix:`, `test:`, `docs:`, `ci:`,
`chore(deps):`. Release semantics:

| Change | Bump |
| --- | --- |
| breaking, `!`, removed/renamed API | major |
| new optional input or output | minor |
| fix, docs, CI, dependency patch | patch |

The tag is created by `release_auto.yaml` when a merged PR carries the
`release` label. Never tag manually. Consumers then bump `?ref=vX.Y.Z`.

`release_auto` creates the release as a **draft**. To publish it after it is
created, use `gh release edit <tag> --repo <repo> --draft=false` — **`gh release publish` is NOT a valid subcommand** (there is no `publish`; the valid release subcommands are create/delete/edit/list/upload/verify/view). The push-triggered `release_on_tag_push`/`Create Draft Release on Tag` workflow may finalize it for you, but if it is still a draft, publish explicitly with `edit --draft=false`.

**The `release` label must exist in the repo** — it is missing in some repos.
Before merging a release PR, ensure it is created and attached:

```terminal
gh label create release -R <repo> --description "Triggers release_auto on merge" --color 0E8A16
gh pr edit <n> -R <repo> --add-label release
```

Trigger shape: module `release_auto.yaml` runs on `pull_request` **closed** with
`paths: '**.tf'` (excludes `examples/**`), guarded by
`merged && contains(labels.*.name,'release')`. So the PR must touch a
non-`examples/` `*.tf`, be merged, and carry the label.

Predicted tag from `semantic-version@v5` (with `bump_each_commit: false`): it evaluates commit messages between the last tag and HEAD. **With no prior tag (first release) it scans the ENTIRE repo history and applies the highest bump found** — `chore`/`fix`/`docs`/`ci` → patch, `feat`/`feature` → minor, `!`/`breaking` → major. So a first release can come out `v0.1.0` or higher from a historical `feat` commit even when the PR is a patch. Confirm the predicted tag (the `tag_tester` comment or the release_auto log line `Version is <x>`) and reconcile `provider_meta.module_name` to it — do not assume a first release is `v0.0.1`.

## Align & test refs to the predicted change (deterministic), else reconcile post-release

When `tag_tester` predicts a new version (the "predicted tag change" comment,
e.g. `v1.8.2 -> v2.0.0`) that is **deterministic** — a `breaking!`/`feat`/`fix`
commit against an EXISTING tag → a specific major/minor/patch — align the refs
inside the same migration PR and **test**:
- update every `?ref=vX.Y.Z` in `README.md` usage examples and every
  `examples/**` self-referencing `source = "...?ref="` pin to the predicted new
  version (don't leave them on the outgoing tag);
- `terraform fmt -check -recursive` must pass; the suite fixture
  (`examples/basic`) must stay VALID; each doc-only example must validate under
  that version.

Because the tag isn't published until after merge, validate a doc-only example
via a temporary local-source swap: `sed -i.bak 's|<module-url>|../..|' file` with
a `|`-delimiter (avoid `/` conflicts), run `terraform init -backend=false` +
`terraform validate -json`, then restore with `mv file.bak file` (or
`git checkout -- file` if the refs are committed). A doc-only example that fails
for an UNRELATED reason (e.g. its own third-party module reports "Missing
required provider") is not a regression of the ref bump — flag it, don't chase it.

When the prediction is **NOT deterministic** — a module's FIRST tag (no prior
tag; `semantic-version` scans the whole repo history and can jump e.g. to
`v0.1.0` from a historical `feat`) — defer ref-alignment. After `release_auto`
creates the real tag, open a `docs:` PR that updates every `?ref=vX.Y.Z` in
`README.md` usage examples and every `examples/**` self-referencing
`source = "...?ref="` pin, and corrects any stale version/constraint prose — all
to the **actual released tag**, never the predicted one, and test those examples
now that the tag exists.

Every module README should also carry a short **release-notification hint** in
its versioning/releases section: GitHub release notifications for the module go
to the **`#platform-map-releases`** Slack channel, so consumers subscribe there
to be alerted to new versions.

**Always display the PR link at the end of a run.** When you have created or
touched a pull request, end the report by giving the full PR URL
(`https://github.com/Mattilsynet/<repo>/pull/<n>`) so the user can jump straight
to it.

## Test fixtures, never examples

The Terratest suite and any E2E CI test must run against dedicated **`tests/fixtures/<case>/`** directories, **never `examples/`**. `examples/` is documentation-only and is never an input to the suite. The canonical `tests/README.md` states this: "`examples/` is documentation only and is never used by the suite." When adding a plan-only case or an E2E fixture, create a new `tests/fixtures/<case>/` that mirrors the relevant example's inputs (with its own `versions.tf`/provider pins), and point the Go test at `./fixtures/<case>` — do not reuse `../examples/<name>`. This keeps the examples free to show human-facing configuration while the fixtures pin exactly what the suite exercises.

## Verification ladder

Run from the repo root, stop at the first failure:

```terminal
terraform fmt -check -recursive
terraform init -backend=false
terraform validate -json
tflint --init && tflint          # if configured
trivy config .                   # if installed
cd tests && go test -v -run Test -timeout 30m
terraform-docs markdown table --output-file README.md --output-mode inject .
```

For a consumer config, finish with a reviewable plan — never an apply:

```terminal
terraform init
terraform plan -no-color
```

## Patch recipes

**Add an input** — `variables.tf` (type, description, default, validation) →
`README.md` regeneration → `examples/<name>/main.tf` if it belongs in the
documented shape → fixture/validation case if behaviour changed.

**Add a validation** — `variables.tf` block → `tests/fixtures/validation/test_vars/invalid_<case>.tfvars`
→ `validationTestCases` entry with the exact error substring.

**Rename a resource** — edit `main.tf` → add `moved { from = ... to = ... }` →
run the ladder → call out the state move in the PR.

**Bump a provider** — `versions.tf` constraint → `terraform init -upgrade` →
`terraform validate` → plan the fixtures → major bump if the provider changed
behaviour.

**Bump a consumer pin** — change `?ref=vX.Y.Z` only → `terraform init` →
`terraform plan` → check for variable deprecations in the module's changelog.

## Anti-patterns

- Editing `*.tfstate*`, `.terraform/`, or `.terraform.lock.hcl` by hand.
- Running `apply`, `destroy`, `import`, `state`, or `-auto-approve`.
- Committing `.tfvars` with real project IDs or secrets.
- Hardcoding project IDs in module defaults; examples use placeholders.
- Unpinned provider constraints, or `>=` on a provider that moves fast.
- Removing an output or renaming a variable in a patch release.
