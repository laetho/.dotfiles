# Terraform module index (Mattilsynet)

Index of the Terraform modules maintained in the `Mattilsynet` org. Used by
terrabench to know what exists and what `?ref=vX.Y.Z` pins should point to.

## Regenerate

```terminal
gh repo list Mattilsynet --limit 500 --json name,isArchived \
  | jq -r '.[] | select(.name|test("^map-tf")) | select(.name|test("-fix$")|not) | select(.isArchived|not) | .name' \
  | sort > /tmp/opencode/map_tf_names.txt

: > /tmp/opencode/modules_index.tsv
while IFS= read -r r; do
  gh repo view "Mattilsynet/$r" --json name,pushedAt,description,latestRelease \
    --jq '"~"+(.name)+"~"+((.pushedAt//"-"))+"~"+((.latestRelease.tagName//"none"))+"~"+((.description//""))'
done < /tmp/opencode/map_tf_names.txt
```

Note: this shell is zsh, so don't `for r in $var` over a newline-delimited
variable (it won't word-split); pipe to `while read` or use `${(f)var}`.
`latestRelease` is `none` when the repo has no published tag (first tag is
manual and the `release` label triggers tags on merged PRs).

## Active modules

| Module | Current | Last pushed | Notes |
| --- | --- | --- | --- |
| `map-tf-api-gateway` | v1.2.1 | 2026-02-03 | |
| `map-tf-bucket-transfer` | v0.1.1 | 2026-11-26 | canonical reference module; **8.x DONE** (provider `~> 8.12`; first release went v0.1.0/v0.1.1) |
| `map-tf-budget` | v0.0.15 | 2026-11-27 | GCP budget; **8.x DONE** |
| `map-tf-cloudrun` | v0.19.2 | 2026-09-25 | pinned by consumers: `map-stats` uses v0.19.0 |
| `map-tf-cloudrunjob` | v0.6.4 | 2026-11-03 | |
| `map-tf-cloudrun-shared-lb` | v2.0.0 | 2026-12-03 | shared LB for cloudrun; **8.x DONE** (`breaking!` major; sets `load_balancing_scheme = "EXTERNAL"` to preserve the classic outer LB) |
| `map-tf-cloudrun-v2` | v0.0.4 | 2026-09-11 | |
| `map-tf-cloudsql` | v1.5.3 | 2026-07-06 | |
| `map-tf-cr-worker-pool` | v0.0.4 | 2026-12-03 | non-HTTP container workloads; **8.x DONE** (needs gen2 `cpu>=1` default) |
| `map-tf-event-engine` | v0.12.7 | 2025-11-26 | |
| `map-tf-gcp-static-egress` | v0.2.3 | 2025-09-10 | NAT via stable IP |
| `map-tf-grafana` | v0.5.4 | 2026-11-18 | serverless grafana |
| `map-tf-managedenvironment` | v1.10.4 | 2026-12-01 | **8.x DONE** — wrapper of the trio (pins workload-identity + budget + baasjob; keeps google-beta via project-factory) |
| `map-tf-nats-leafnode` | — | 2025-12-22 | provider `~> 8.12`; no tag yet (first-release whole-history-scan applies) |
| `map-tf-pubsub` | v0.0.7 | 2026-11-30 | **8.x DONE** (provider `~> 8.12`, dropped `google-beta`, CFT `~> 8.9`) |
| `map-tf-workload-identity` | v1.2.3 | 2026-11-30 | **8.x DONE** |

**8.x rollout status:** 16 active modules. **8 done** (`map-tf-bucket-transfer`, `map-tf-pubsub`, `map-tf-budget`, `map-tf-workload-identity`, `map-tf-managedenvironment`, `map-tf-cr-worker-pool`, `map-tf-cloudrun-shared-lb`, `map-tf-nats-leafnode`), **8 pending**. `map-tf-grafana` **v0.5.5 in progress** (PR #14), `map-tf-event-engine` accepts 8.x (no upper pin). Untagged: `map-tf-nats-leafnode` (first-release whole-history-scan applies there).

## Archived

- `map-tf-wasmcloud-cr` (archived)

## Related (not module repos)

- `wf-map-tf-releases` — reusable release/CI workflows (`@v0`).
- `terraform-provider-mapv2` — a Terraform provider, not a module.
- Consumer configs live in `map-operations` (`map-*` dirs) and
  `map-operations/terragrunt/envs/*`.
