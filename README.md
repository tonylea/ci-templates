# ci-templates

Reusable GitHub Actions workflows.
Every repo runs the same three stages, linting, testing and versioning, built from these templates for whichever stacks it holds.

## How it fits together

- **Templates** live here, one per stage and stack, each a single job called with `workflow_call`.
- **Stage files** live in each repo: `linting.yml`, `testing.yml` and `versioning.yml`, plus any extra stages such as `building.yml`.
  Each calls the templates for the stacks that repo holds.
- **A gate job** ends each pull request stage file and is named after the stage.
  It is the required check, so the checks on `main` stay `linting` and `testing` whatever stacks a repo holds.
  Skipped jobs pass the gate; failed or cancelled ones don't.
- **Versioning** runs on `main` only, on pushes and on a manual run.
  It checks nothing on a pull request, so it isn't a required check and needs no gate.

## Naming

GitHub only finds reusable workflows directly in `.github/workflows/`, so the name carries the structure:

```text
<stage>-<stack>[-<kind>].yml
```

`common` is the stack every repo uses.
Stage files have no stack: `linting.yml`, `testing.yml`, `versioning.yml`.

## Templates

| Template | Does | Inputs |
| --- | --- | --- |
| `linting-common.yml` | Workflows (actionlint), Markdown, spelling, secrets. Pull requests only. Commit messages are left to each repo's commit-msg hook, since a pushed message can't be fixed. | none |
| `linting-ansible.yml` | ansible-lint, installing collections from `requirements.yml` if there is one | `working-directory` |
| `testing-ansible-molecule.yml` | Turns the runner's swap off, as on the nodes, then `molecule test` | `working-directory`, `runs-on` (ARM by default), `scenario` (`default` by default) |
| `changes-ansible-role.yml` | Reports (output `role`) whether a pull request touched Ansible's standard role folders, `molecule/`, the requirements files, `.ansible-lint` or the workflows. Not a stage: a role's stage files run their Ansible jobs only when it's `'true'`. | none |
| `linting-helm.yml` | `helm lint --strict`, then `helm template` checked by kubeconform (`-strict`) against the cluster's Kubernetes version, custom resources against `datreeio/CRDs-catalog`. CustomResourceDefinitions are skipped, since kubeconform has no schema for them. Once per `ci/*-values.yaml`, or once with the defaults if there are none. | `working-directory`, `kubernetes-version` |
| `linting-helm-images.yml` | Trivy scans every image the chart renders, once per `ci/*-values.yaml` or once with the defaults, failing only on CRITICAL vulnerabilities that have a fix. | `working-directory` |
| `testing-helm-unittest.yml` | helm-unittest, from the chart's `tests/*_test.yaml` | `working-directory` |
| `testing-helm-kind.yml` | Applies the chart's setup kustomization (CRDs, Secrets) into the namespace `ct` of a kind cluster on ARM, then `ct install` there, once per `ci/*-values.yaml`. | `working-directory`, `setup-path` (`ci/kind` in the chart by default) |
| `changes-helm-chart.yml` | Reports (output `chart`) whether a pull request touched anything but Markdown, `LICENSE` and the repo's own tooling. Not a stage: a chart's stage files run their Helm jobs only when it's `'true'`. | none |
| `linting-terraform.yml` | `terraform fmt` and `validate`, initialised without a backend, then Trivy's misconfiguration checks, failing on HIGH and CRITICAL. | `working-directory` |
| `testing-terraform.yml` | `terraform test`, from the module's `*.tftest.hcl`, initialised without a backend. | `working-directory` |
| `linting-yaml.yml` | yamllint `--strict`, skipping whatever the repo's `.yamllint` ignores, installed from `requirements-yaml.txt`. | `working-directory` |
| `linting-domains.yml` | Fails on any tracked line holding one of the given domains, dotted or dashed, or a private IPv4 address (the RFC 1918 ranges) alone, in CIDR notation or in a range, reporting file and line only. Test values should use 192.0.2.0/24 and a `.invalid` domain. | secret `domains`, separated by spaces |
| `changes-homelab.yml` | For the homelab repos (the category repos and homelab-platform), reports which chart folders (`charts`), Terraform folders (`terraform`: each folder in `terraform/`, or `terraform/` alone where it holds `.tf` files itself) and Molecule scenarios (`scenarios`) a pull request touched, as JSON lists, and whether it touched `ansible/` (`ansible`, which is only ever true when `ansible/` exists). A workflow change counts as touching everything. Not a stage: a homelab repo's stage files run a matrix over each list. | `chart-folders`, the glob of chart folders (`helm/*` by default; `helm/*/*` for `helm/<category>/<chart>`) |
| `versioning-common.yml` | commit-and-tag-version, then pushes the release commit and tag and creates the GitHub release, when commits of a release type or breaking changes have landed since the last tag, or, in a repo with no tags, anywhere in its history. Fails on any ref but `main`. | `release-types` (`feat\|fix` by default); `release-as`, an exact `MAJOR.MINOR.PATCH` to release whatever the commit types (empty by default); secret `release-deploy-key`; output `version`, the tag released or empty |
| `versioning-helm.yml` | Packages the released chart, attaches it to the GitHub release, and merges it into the Helm repository's `index.yaml` on the repo's GitHub Pages. Call it after `versioning-common.yml`, only when that released. | `version`, `working-directory` |

The tools come from each repo's own `package.json` and `requirements-*.txt`, the same versions its local hooks use; the Helm tools are pinned in the templates.
A repo names the files to bump in its `.versionrc.json`; a chart repo lists `Chart.yaml` there, so the chart's version is the repo's release.

## Using them

Pin an exact release, never `main`:

```yaml
# .github/workflows/linting.yml
name: Linting

on:
  pull_request:

jobs:
  changes:
    uses: tonylea/ci-templates/.github/workflows/changes-ansible-role.yml@v1.3.0

  common:
    uses: tonylea/ci-templates/.github/workflows/linting-common.yml@v1.3.0

  ansible:
    needs: [changes]
    if: needs.changes.outputs.role == 'true'
    uses: tonylea/ci-templates/.github/workflows/linting-ansible.yml@v1.3.0

  linting:
    needs: [changes, common, ansible]
    if: always()
    runs-on: ubuntu-24.04
    steps:
      - name: Every linting job passed
        if: contains(needs.*.result, 'failure') || contains(needs.*.result, 'cancelled')
        run: exit 1
```

`versioning.yml` runs on pushes to `main`, and on a manual run to release an exact version through `release-as`. It grants what the template needs:

```yaml
# .github/workflows/versioning.yml
name: Versioning

on:
  push:
    branches: [main]
  workflow_dispatch:
    inputs:
      release-as:
        description: An exact version to release, such as 1.0.0. Empty releases by the commit types.
        default: ""

jobs:
  common:
    uses: tonylea/ci-templates/.github/workflows/versioning-common.yml@v1.3.0
    permissions:
      contents: write
    with:
      release-as: ${{ inputs.release-as }}
    secrets:
      release-deploy-key: ${{ secrets.RELEASE_DEPLOY_KEY }}
```

A chart repo publishes each release to the Helm repository on its GitHub Pages, which must deploy from GitHub Actions:

```yaml
# .github/workflows/versioning.yml
name: Versioning

on:
  push:
    branches: [main]

jobs:
  release:
    uses: tonylea/ci-templates/.github/workflows/versioning-common.yml@v1.3.0
    permissions:
      contents: write
    secrets:
      release-deploy-key: ${{ secrets.RELEASE_DEPLOY_KEY }}

  publish:
    needs: [release]
    if: needs.release.outputs.version != ''
    uses: tonylea/ci-templates/.github/workflows/versioning-helm.yml@v1.3.0
    permissions:
      contents: write
      pages: write
      id-token: write
    with:
      version: ${{ needs.release.outputs.version }}
```

## Changing a template

Callers pin releases, so a change only reaches a repo when its pin is bumped.
Changing a template's inputs or what it needs from callers breaks them: commit it as a breaking change (`feat!:`) so it gets a major version.

This repo's own stage files call the templates from the same commit, and `tests/` holds what they run against, so a pull request tests its template changes for real.
