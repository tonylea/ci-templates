# Changelog

All notable changes to this project will be documented in this file. See [commit-and-tag-version](https://github.com/absolute-version/commit-and-tag-version) for commit guidelines.

## [2.2.0](https://github.com/tonylea/ci-templates/compare/v2.1.0...v2.2.0) (2026-12-30)

### Features

* **changes-homelab:** treat terraform/ as one folder where it holds the root module ([44b36d4](https://github.com/tonylea/ci-templates/commit/44b36d4de2c392091bfac7c425eab9a501b19680))

## [2.1.0](https://github.com/tonylea/ci-templates/compare/v2.0.1...v2.1.0) (2026-12-12)

### Features

* **versioning-common:** add release-as and fail unless run on main ([08cc2de](https://github.com/tonylea/ci-templates/commit/08cc2de01f8ec3294f0707c74419da4d5634de7e))

### Bug Fixes

* **versioning-common:** release a repo with no tags only when its history holds a release commit ([fd45d53](https://github.com/tonylea/ci-templates/commit/fd45d53d33ed758d7b809b28c25a4cf4b2b9866e))

## [2.0.1](https://github.com/tonylea/ci-templates/compare/v2.0.0...v2.0.1) (2026-12-09)

### Bug Fixes

* **linting-helm:** skip CustomResourceDefinitions in kubeconform ([718a0e4](https://github.com/tonylea/ci-templates/commit/718a0e4ce0457e223b6f5d1cc2bc629df75e21e6))

## [2.0.0](https://github.com/tonylea/ci-templates/compare/v1.5.0...v2.0.0) (2026-12-09)

### ⚠ BREAKING CHANGES

* callers must use changes-homelab.yml in place of
  changes-homelab-category.yml.

### Features

* rename changes-homelab-category to changes-homelab ([35e309b](https://github.com/tonylea/ci-templates/commit/35e309b7fe573822190c05fcc0a3bd0f4e3d3024))

### Bug Fixes

* report ansible as touched only where an ansible folder exists ([e3cf829](https://github.com/tonylea/ci-templates/commit/e3cf829e1abdf1af3fec07339b849c962ba1ef2b))

## [1.5.0](https://github.com/tonylea/ci-templates/compare/v1.4.1...v1.5.0) (2026-12-09)

### Features

* fail the leak check on any private IPv4 address ([bc8d2ac](https://github.com/tonylea/ci-templates/commit/bc8d2ac7433c9858d9390ab543c90ce40e26a094))
* let a category-style repo name where its charts sit ([bebe260](https://github.com/tonylea/ci-templates/commit/bebe260717354aa80e8434f571b870f7bc6d6b9e))

## [1.4.1](https://github.com/tonylea/ci-templates/compare/v1.4.0...v1.4.1) (2026-12-09)

### Bug Fixes

* check a wrapper chart's own templates without testing the chart it wraps ([672f338](https://github.com/tonylea/ci-templates/commit/672f338e538e164d3e6ff86ad9d7ee40080d7c68))
* check Terraform on 1.11.3, the version Semaphore runs ([39b05ea](https://github.com/tonylea/ci-templates/commit/39b05eae0069972ddd36ddde4049430fc4eac808))

## [1.4.0](https://github.com/tonylea/ci-templates/compare/v1.3.4...v1.4.0) (2026-12-08)

### Features

* add the checks homelab category repos need ([19b212d](https://github.com/tonylea/ci-templates/commit/19b212dfeb95d499190e7c3c1c782777e5a1cb36))
* **testing-ansible-molecule:** test a chosen Molecule scenario ([994b5b1](https://github.com/tonylea/ci-templates/commit/994b5b1a0434a41430502b69a72d1f1e488f0a88))
* **versioning-common:** let callers choose which commit types release ([d23bdbc](https://github.com/tonylea/ci-templates/commit/d23bdbc595b838601d7959dd05be2b5488dde5c2))

### Bug Fixes

* **linting-common:** leave commit messages to the commit-msg hook ([3b37ac3](https://github.com/tonylea/ci-templates/commit/3b37ac3fe465269bbefbff68841bb8185b0a2cf2))

## [1.3.4](https://github.com/tonylea/ci-templates/compare/v1.3.3...v1.3.4) (2026-11-21)

### Bug Fixes

* test a chart with a fresh kind install only, so a deliberate breaking change can pass ([141fa92](https://github.com/tonylea/ci-templates/commit/141fa92cd620e3482b91e77f5e381f0b228b188c))

## [1.3.3](https://github.com/tonylea/ci-templates/compare/v1.3.2...v1.3.3) (2026-11-21)

### Bug Fixes

* wait for the Pages artifact to be listed before deploying it ([aca65da](https://github.com/tonylea/ci-templates/commit/aca65dab280c0c994c9f83dad2e34635ed08850d))

## [1.3.2](https://github.com/tonylea/ci-templates/compare/v1.3.1...v1.3.2) (2026-11-21)

### Bug Fixes

* let a failed Helm publish be re-run once its package is attached ([d8fc28b](https://github.com/tonylea/ci-templates/commit/d8fc28b53f220172b6e7884b941fc7fd8fa292f1))

## [1.3.1](https://github.com/tonylea/ci-templates/compare/v1.3.0...v1.3.1) (2026-11-14)

### Bug Fixes

* wait for CRDs in the kind setup only when it applies some ([00c34a3](https://github.com/tonylea/ci-templates/commit/00c34a337d9d109652a89e457d49d81c996eda3d))

## [1.3.0](https://github.com/tonylea/ci-templates/compare/v1.2.0...v1.3.0) (2026-11-12)

### Features

* lint, test and publish Helm charts ([41056fa](https://github.com/tonylea/ci-templates/commit/41056fa6de757bffd22772599b512b4f8c138571))
* report the version versioning-common released as its output ([3fc3beb](https://github.com/tonylea/ci-templates/commit/3fc3beb7299b8bf8ab5170e1b8728f074164d0d7))

### Documentation

* describe the Helm templates and how a chart repo publishes ([4608b01](https://github.com/tonylea/ci-templates/commit/4608b01f797fc8ee7f9491aafa6be9b847de3ae3))

## [1.2.0](https://github.com/tonylea/ci-templates/compare/v1.1.1...v1.2.0) (2026-11-09)

### Features

* report whether a pull request touched an Ansible role's code, tests or CI ([40067e9](https://github.com/tonylea/ci-templates/commit/40067e9ad11308f83f07d95d79adbbe818b355eb))

### Documentation

* add a contributing guide ([1f702ff](https://github.com/tonylea/ci-templates/commit/1f702ff0ddc4856e56bb914d9a23c87e084b3567))
* put each sentence of the README on its own line ([f3679f1](https://github.com/tonylea/ci-templates/commit/f3679f1dbe631dd01464a46808c74803ee0e5e77))

## [1.1.1](https://github.com/tonylea/ci-templates/compare/v1.1.0...v1.1.1) (2026-11-08)

### Bug Fixes

* install collections without ansible-core's Galaxy response cache, which fails at random ([d565b99](https://github.com/tonylea/ci-templates/commit/d565b99529d791dcd56825a1d3487fb6cc96a233))

## [1.1.0](https://github.com/tonylea/ci-templates/compare/v1.0.0...v1.1.0) (2026-11-08)

### Features

* turn the runner's swap off before Molecule, as the nodes run without it ([ccdfcb8](https://github.com/tonylea/ci-templates/commit/ccdfcb8c9115a224167bccec31552983829ebd84))

### Documentation

* versioning runs on main only and isn't a required check ([0727600](https://github.com/tonylea/ci-templates/commit/072760063cc75d9e239de339f08891ae0719414a))

## 1.0.0 (2026-11-08)

### Features

* add linting, testing and versioning templates for common and Ansible repos ([a92b2ee](https://github.com/tonylea/ci-templates/commit/a92b2ee26d528663d35b941bca7167de9ce61ba7))
