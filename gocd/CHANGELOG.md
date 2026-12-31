<!--
Entries are "* <Kind>: <description>", where <Kind> is optional and one of Added, Changed, Deprecated, Removed, Fixed
or Security (default Changed). The latest section must match the version in Chart.yaml; it is used for the GitHub
release notes and Artifact Hub changelog. See .github/scripts/changelog.py
-->
### 2.21.0
* Changed: Bump GoCD version to 26.3.0 ([release notes](https://www.gocd.org/releases/#26.3.0))
* Security: Includes security fixes from GoCD 26.3.0 and its dependencies
### 2.20.2
* Changed: Publish release notes to GitHub releases and the Artifact Hub changelog (thanks to @chadlwilson)
* Fixed: Artifact Hub image references to use the published `v`-prefixed tags (thanks to @chadlwilson)
### 2.20.1
* Add a `gocd.labels` template helper, usable from `extraObjects` to apply the chart's standard labels (thanks to @chadlwilson)
* Add Kubernetes recommended labels (`app.kubernetes.io/*`) to all resources and support `commonLabels` (thanks to @chadlwilson)
### 2.20.0
* Add generic escape hatch to deploy additional objects (thanks to @12345ieee & @chadlwilson)
* Add a HTTPRoute implementation (thanks to @12345ieee & @chadlwilson)
* Bump pre-installed elastic agent plugin to latest patched version with locked checksum (thanks to @chadlwilson)
### 2.19.0
* [faf7f50](https://github.com/gocd/helm-chart/commit/faf7f50): Bump up GoCD Version to 26.2.0
### 2.18.1
* Bump pre-installed elastic agent plugin to latest patched version (thanks to @chadlwilson)
### 2.18.0
* [66b3caa](https://github.com/gocd/helm-chart/commit/66b3caa): Bump up GoCD Version to 26.1.0
### 2.17.2
* Bump pre-installed elastic agent plugin to latest patched version (thanks to @chadlwilson)
### 2.17.1
* Bump pre-installed elastic agent plugin to latest patched version (thanks to @chadlwilson)
### 2.17.0
* [845c868](https://github.com/gocd/helm-chart/commit/845c868): Bump up GoCD Version to 25.4.0
### 2.16.2
* Bump pre-installed elastic agent plugin to latest patched version (thanks to @chadlwilson)
### 2.16.1
* Use fully qualified names for image repositories for CRI-O 1.34 compatibility (thanks to @12345ieee)
### 2.16.0
* Remove the docker-registry-artifact-plugin from the pre-installed plugins since it is little used, and as an artifact plugin must be bootstrapped to agents which imposes a start-up speed tax.
* Bump kubernetes-elastic-agent plugin to latest patched version (thanks to @chadlwilson)
### 2.15.2
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.15.1
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.15.0
* [e29dc96](https://github.com/gocd/helm-chart/commit/e29dc96): Bump up GoCD Version to 25.3.0
### 2.14.2
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.14.1
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.14.0
* [cbc1d6e](https://github.com/gocd/helm-chart/commit/cbc1d6e): Bump up GoCD Version to 25.2.0
### 2.13.2
* Improve ArtifactHub annotations (thanks to @chadlwilson)
### 2.13.1
* Populate additional ArtifactHub annotations (thanks to @chadlwilson)
### 2.13.0
* Add support for modelling static agents as StatefulSets (thanks to @12345ieee)
### 2.12.1
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.12.0
* [f5dfbbb](https://github.com/gocd/helm-chart/commit/f5dfbbb): Bump up GoCD Version to 25.1.0
### 2.11.0
* [667e2e1](https://github.com/gocd/helm-chart/commit/667e2e1): Bump up GoCD Version to 24.5.0
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.10.1
* Switch to a Chainguard bash image for testing (thanks to @chadlwilson)
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.10.0
* [aa45b5f](https://github.com/gocd/helm-chart/commit/aa45b5f): Bump up GoCD Version to 24.4.0
### 2.9.3
* Ensure agent is listening on correct interface when health check enabled (thanks to @chadlwilson and @12345ieee)
### 2.9.2
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.9.1
* Bump chart test images to latest patched versions (thanks to @chadlwilson)
### 2.9.0
* [1a17fc0](https://github.com/gocd/helm-chart/commit/1a17fc0): Bump up GoCD Version to 24.3.0
### 2.8.1
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.8.0
* [76329cd](https://github.com/gocd/helm-chart/commit/76329cd): Bump up GoCD Version to 24.2.0
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.7.1
* Update kubernetes elastic agent plugin to [v4.1.0.541](https://github.com/gocd/kubernetes-elastic-agents/releases/tag/v4.1.0-541))
### 2.7.0
* [b405512](https://github.com/gocd/helm-chart/commit/b405512): Bump up GoCD Version to 24.1.0
* Update default agent image to gocd-agent-wolfi
* Update kubernetes elastic agent plugin to [v4.1.0-539](https://github.com/gocd/kubernetes-elastic-agents/releases/tag/v4.1.0-539)
### 2.6.2
* Bump pre-installed plugins and chart test images to latest patched versions (thanks to @chadlwilson)
### 2.6.1
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.6.0
* Upgrades the elastic agent plugin to `v4`, which enables auto-configuration and auto-refresh of service account tokens
  when installed via this Helm chart. If you run your server in namespace `xxx` but rely on the plugin to create pods in
  the `default` namespace, you will need to set the namespace in your elastic profiles to `default` before upgrading.
  See [v4.0.0-505](https://github.com/gocd/kubernetes-elastic-agents/releases/tag/v4.0.0-505).
* For new servers, the default elastic agent profiles are no longer privileged, and use the same image as the Helm chart
  rather than the `dind` image. Since Kubernetes no longer defaults to use of dockerd, it no longer makes sense to default
  or suggest dind images as elastic agent images. 
* Preconfigure script config map is no longer installed during an agent-only installation.
* Agent service account tokens are no longer auto-mounted into pods by default.
### 2.5.2
* Bump elastic agent plugin to [v3.9.1-501](https://github.com/gocd/kubernetes-elastic-agents/releases/tag/v3.9.1-501)
### 2.5.1
* Change default agent image to one based on Alpine 3.19
### 2.5.0
* [d42c7ea](https://github.com/gocd/helm-chart/commit/d42c7ea): Bump up GoCD Version to 23.5.0
### 2.4.3
* Bump testing tool image to latest version
### 2.4.1
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.4.0
* [ee7708f](https://github.com/gocd/helm-chart/commit/ee7708f): Bump up GoCD Version to 23.4.0
### 2.3.1
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.3.0
* [c8a6601](https://github.com/gocd/helm-chart/commit/c8a6601): Bump up GoCD Version to 23.3.0
### 2.2.1
* Change default agent image to one based on Alpine 3.18
### 2.2.0
* [1c5f283](https://github.com/gocd/helm-chart/commit/1c5f283): Bump up GoCD Version to 23.2.0
### 2.1.8
* Bump docker-registry-artifact-plugin to latest patched version (thanks to @chadlwilson)
### 2.1.7
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.1.6
* Bump Chart test images/tools to latest patched versions (thanks to @chadlwilson)
### 2.1.5
* Add rbac.extraRules to allow granting gocd cluster role more permissions if needed (thanks to @voanhduy1512)
### 2.1.4
* Bump docker-registry-artifact-plugin to latest patched version (thanks to @chadlwilson)
### 2.1.3
* Bump docker-registry-artifact-plugin to latest patched version (thanks to @chadlwilson)
### 2.1.2
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.1.1
* Bump Chart test tool images to latest patched versions (thanks to @chadlwilson)
### 2.1.0
* [2b8f3fa](https://github.com/gocd/helm-chart/commit/2b8f3fa): Bump up GoCD Version to 23.1.0
### 2.0.4
* Fixed indentation misalignment in gocd-agent-deployment
### 2.0.3
* Remove permissions unnecessary for elastic agents from default ClusterRole
### 2.0.2
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
* Bump Helm test tools to latest versions (thanks to @chadlwilson)
### 2.0.1
* Test against Kubernetes 1.26.0 (thanks to @chadlwilson)
* Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 2.0.0
* [5f5f69a8](https://github.com/gocd/helm-chart/commit/5f5f69a8): Require Kubernetes 1.20+ for use with chart (drops support for EOL Kubernetes versions) (thanks to @chadlwilson)
* [5f5f69a8](https://github.com/gocd/helm-chart/commit/5f5f69a8): Change default behaviour of persistent volumes to check permissions only on the root (thanks to @chadlwilson)
* [54e7a937](https://github.com/gocd/helm-chart/commit/54e7a937): Bump pre-installed plugins to latest patched versions (thanks to @chadlwilson)
### 1.43.0
* [d685e31](https://github.com/gocd/helm-chart/commit/d685e31): Bump up GoCD Version to 22.3.0
### 1.42.2
* [1b19b4e1](https://github.com/gocd/helm-chart/commit/1b19b4e1): Use GoCD Agent Alpine 3.16 images by default
* [ebcf1558](https://github.com/gocd/helm-chart/commit/ebcf1558), [4e302d26](https://github.com/gocd/helm-chart/commit/4e302d26): Bump testing images to later versions
### 1.42.1
* [0df35fa1](https://github.com/gocd/helm-chart/commit/0df35fa1): Bump testing images to later versions
### 1.42.0
* [afd2c64](https://github.com/gocd/helm-chart/commit/afd2c64): Bump up GoCD Version to 22.2.0
### 1.41.1
* [9a40e5ac](https://github.com/gocd/helm-chart/commit/9a40e5ac): Bump Kubernetes Elastic Agent plugin version from 3.8.1 to 3.8.2
* [6c544cfd](https://github.com/gocd/helm-chart/commit/6c544cfd): Bump Docker Registry Artifact plugin version from 1.3.0 to 1.3.1
### 1.41.0
* [68a8a81](https://github.com/gocd/helm-chart/commit/68a8a81): Bump up GoCD Version to 22.1.0
### 1.40.8
* [88d8bd96](https://github.com/gocd/helm-chart/commit/88d8bd96): Bump Kubernetes Elastic Agent plugin version from 3.8.0 to 3.8.1
### 1.40.7
* [6aa8bec7](https://github.com/gocd/helm-chart/commit/6aa8bec7): Bump Docker Registry Artifact plugin version from 1.1.0 to 1.3.0
### 1.40.6
* [c241e28f](https://github.com/gocd/helm-chart/commit/c241e28f): Remove deprecated `agent.env.agentAutoRegisterEnvironemnts` value which was scheduled for removal 3 years ago.
### 1.40.5
* [344a65bf](https://github.com/gocd/helm-chart/commit/344a65bf): Bump Kubernetes Elastic Agent plugin version from 3.7.1 to 3.8.0
### 1.40.4
* [52edbcbb](https://github.com/gocd/helm-chart/commit/52edbcbb): Switch to a smaller helm test-related image (thanks to @chadlwilson)
### 1.40.3
* [e59be113](https://github.com/gocd/helm-chart/commit/e59be113): Use fixed SHA digest for helm test-related image (thanks to @chadlwilson)
### 1.40.2
* [54b481fb](https://github.com/gocd/helm-chart/commit/54b481fb): Bump Alpine agent image version from 3.14 to 3.15 (thanks to @chadlwilson)
### 1.40.1
* [b5c3af3f](https://github.com/gocd/helm-chart/commit/b5c3af3f): Support imagePullSecrets for server, static agent and tests (thanks to @brettcurtis and @chadlwilson)
### 1.40.0
* [b957448](https://github.com/gocd/helm-chart/commit/b957448): Bump up GoCD Version to 21.4.0
### 1.39.8
* [6e265688](https://github.com/gocd/helm-chart/commit/6e265688): Add ability to configure ingressClassName (thanks to @chadlwilson)
### 1.39.7
* [77fbc5d0](https://github.com/gocd/helm-chart/commit/77fbc5d0): Add ability to annotate service accounts (thanks to @nalbam)
### 1.39.6
* [d85dbb31](https://github.com/gocd/helm-chart/commit/d85dbb31): Disable chart test resource creation by default (thanks to @chadlwilson)
### 1.39.5
* [7eeb56c4](https://github.com/gocd/helm-chart/commit/7eeb56c4): Reworking chart testing to use recent images and avoid creating resources by default (thanks to @chadlwilson)
### 1.39.4
* [eba20d2](https://github.com/gocd/helm-chart/commit/eba20d2): Add ability to configure server and agent fsGroupChangePolicy (thanks to @chadlwilson)
### 1.39.3
* [b778db9](https://github.com/gocd/helm-chart/commit/b778db9): Add ability to set server priorityClassName (thanks to @jdmulloy)
### 1.39.2
* [c12c74c](https://github.com/gocd/helm-chart/commit/c12c74c): Correct Ingress compatibility with Kubernetes 1.22 (thanks to @chadlwilson)
### 1.39.1
* [e584fd9](https://github.com/gocd/helm-chart/commit/e584fd9): Bump Alpine agent image variant from 3.12 to 3.14
### 1.39.0
* [57cbe84](https://github.com/gocd/helm-chart/commit/57cbe84): Bump up GoCD Version to 21.3.0
### 1.37.0
* [5e413e6](https://github.com/gocd/helm-chart/commit/5e413e6): Bump up GoCD Version to 21.2.0
### 1.36.0
* [8635e14](https://github.com/gocd/helm-chart/commit/8635e14): Update the gocd agent image used
### 1.35.0
* [b4d695c](https://github.com/gocd/helm-chart/commit/b4d695c): Bump up GoCD Version to 21.1.0
### 1.34.0
* [6d5a7f6](https://github.com/gocd/helm-chart/commit/commit/6d5a7f6): Bump up GoCD Version to 20.10.0
### 1.32.0
* [c656595](https://github.com/gocd/helm-chart/commit/c656595): Bump up GoCD Version to 20.9.0
### 1.31.0
* [44d55ea](https://github.com/kubernetes/charts/commit/44d55ea): Bump up GoCD Version to 20.8.0
### 1.30.3
* [3b9e171](https://github.com/gocd/helm-chart/commit/3b9e171): Move GoCD Helm Chart readme to gocd repository
### 1.30.2
* [5eda166](https://github.com/kubernetes/charts/commit/5eda166): Update CHANGELOG
### 1.30.1
* [ab0774e](https://github.com/kubernetes/charts/commit/ab0774e): Update README.md
### 1.30.0
* [e97a5d88f](https://github.com/kubernetes/charts/commit/e97a5d88f): Bump up GoCD Version to 20.7.0
### 1.29.0
* [87542e79c](https://github.com/kubernetes/charts/commit/87542e79c): Bump up GoCD Version to 20.6.0
### 1.28.0
* [c19e2c796](https://github.com/kubernetes/charts/commit/c19e2c796): Bump up GoCD Version to 20.5.0
### 1.27.0
* [57cd4b264](https://github.com/kubernetes/charts/commit/57cd4b264): Bump up GoCD Version to 20.4.0
### 1.26.1
* [7a9cd1bb4](https://github.com/kubernetes/charts/commit/7a9cd1bb4): Updated permissions of files in ~/.ssh directory

### 1.26.0
* [ec6b96f](https://github.com/kubernetes/charts/commit/ec6b96f): Bump up GoCD Version to 20.3.0
### 1.25.1

* [b70dd76](https://github.com/kubernetes/charts/commit/b70dd76): Update k8s supported versions to 1.14+.

### 1.25.0

* [21277f47](https://github.com/kubernetes/charts/commit/21277f47): Add docs for ingress

### 1.24.0

* [5b3b6e173](https://github.com/kubernetes/charts/commit/5b3b6e173): Update docs to mention about TLS changes
* [c10bb1088](https://github.com/kubernetes/charts/commit/c10bb1088): Remove usages of 8154 https port

### 1.23.0
* [efc2c8c](https://github.com/kubernetes/charts/commit/efc2c8c): Bump up GoCD Version to 20.2.0

### 1.22.1
* [b856007](https://github.com/kubernetes/charts/commit/b856007): Ingress version api change
* [e2f27a9](https://github.com/kubernetes/charts/commit/e2f27a9): Quote ingress host

### 1.22.0
* [bcd9825](https://github.com/kubernetes/charts/commit/bcd9825): Bump up GoCD Version to 20.1.0

### 1.21.0
* [e4ffdda](https://github.com/kubernetes/charts/commit/e4ffdda): Bump up GoCD Version to 19.12.0
### 1.20.1
* [671812f5a](https://github.com/kubernetes/charts/commit/671812f5a): Update OWNERS list

### 1.20.0
* [83552c9](https://github.com/kubernetes/charts/commit/83552c9): Bump up GoCD Version to 19.11.0

### 1.19.3
* [afd78ccd8](https://github.com/kubernetes/charts/commit/afd78ccd8): GoCD server sidecar containers

### 1.19.2
* [cacab5e62](https://github.com/kubernetes/charts/commit/cacab5e62): GoCD agents postStart lifecycle hooks

### 1.19.1
* [00e10170c](https://github.com/kubernetes/charts/commit/00e10170c): Add support for specifying tolerations on both the GoCD server and agent pods

### 1.19.0
* [9cfa1b98b](https://github.com/kubernetes/charts/commit/9cfa1b98b): Bump up GoCD Version to 19.10.0
* [10e7c8e3a](https://github.com/kubernetes/charts/commit/10e7c8e3a): Use latest GoCD APIs in preconfigure script
* [7cba0ba63](https://github.com/kubernetes/charts/commit/7cba0ba63): Bump up kubernetes elastic agent plugin version to v3.4.0

### 1.18.2
* [f8cf63789](https://github.com/kubernetes/charts/commit/f8cf63789): Add information about adding plugins

### 1.18.1
* [a01bba93b](https://github.com/kubernetes/charts/commit/a01bba93b): Bump up kubernetes plugin version to v3.2.0

### 1.18.0
* [d890eaf](https://github.com/kubernetes/charts/commit/d890eaf): Bump up GoCD Version to 19.9.0

### 1.17.0
* [5916a7b](https://github.com/kubernetes/charts/commit/5916a7b): Bump up GoCD Version to 19.8.0

### 1.16.1

* [c70a0b189](https://github.com/kubernetes/charts/commit/c70a0b189): Bump up kubernetes plugin version to v3.1.0

### 1.16.0

* [7872692](https://github.com/kubernetes/charts/commit/7872692): Update Pipeline config API version, use getting started repo's script for task

### 1.15.0

* [723e309](https://github.com/kubernetes/charts/commit/723e309):
- Bump up GoCD Version to 19.7.0

### 1.14.0

* [c191fb46c](https://github.com/kubernetes/charts/commit/c191fb46c):

- Bump up GoCD Version to 19.6.0
- Add an option to specify security constraint for server and agent pod.
- Remove `server.env.goServerSystemProperties` in favor of `server.env.goServerJvmOpts`
- Remove `server.env.goAgentSystemProperties` in favor of `server.env.goAgentJvmOpts`

### 1.13.0

* [484a09ef1](https://github.com/kubernetes/charts/commit/484a09ef1):

- Bump up GoCD docker registry artifact plugin version from v1.0.1-92 to v1.1.0-104

### 1.12.0

* [fa4bef2](https://github.com/kubernetes/charts/commit/fa4bef2):

- Update API versions of Deployment and RBAC resources

### 1.11.0

* [8207b8c](https://github.com/kubernetes/charts/commit/8207b8c):

- Bump up GoCD Version to 19.5.0

### 1.10.0

* [554019b](https://github.com/kubernetes/charts/commit/554019b):

- Bump up GoCD Version to 19.4.0

### 1.9.1

- Add support for Deployment and Pod annotations.

### 1.9.0

- Bump up k8s elastic agent plugin to latest.
- Bump up GoCD Version to 19.3.0

### 1.8.1

* [0f99647](https://github.com/helm/charts/commit/0f99647):

- Update docker registry artifact plugin to latest stable release.

### 1.8.0

* [8ec8c89](https://github.com/helm/charts/commit/8ec8c89):

- Update agent image to gocd-agent-alpine-3.9

* [dcd3332](https://github.com/helm/charts/commit/dcd3332):

- Introduce server and agent pre stop hooks for users to optionally provide pre stop scripts.

### 1.7.1

* [0b0e2bf](https://github.com/kubernetes/charts/commit/0b0e2bf):

- Bump k8s elastic agent plugin to latest.

### 1.7.0

* [908b129](https://github.com/kubernetes/charts/commit/908b129):

- Bump up GoCD Version to 19.2.0

### 1.6.6

* [84bd7fe](https://github.com/kubernetes/charts/commit/f44d408):

- If there is no host in template ingress.yaml, use default backend.

### 1.6.5

* [f44d408](https://github.com/kubernetes/charts/commit/f44d408):

- Bump up GoCD Version to 19.1.0

### 1.6.4

* [ec15367](https://github.com/kubernetes/charts/commit/ec15367):

- Bump up the version of docker registry artifact plugin to latest.

### 1.6.3

* [bca4092f](https://github.com/kubernetes/charts/commit/bca4092f):
  - Fixes regression of functionality that allows for extra volumes and mounts regardless of whether persistence and ssh is enabled

### 1.6.2

* [fe985d7](https://github.com/kubernetes/charts/commit/fe985d7):
  - Deprecate agent.env.agentAutoRegisterEnvironemnts in favour of agent.env.agentAutoRegisterEnvironments.

  *Please note that the deprecated property will be removed in GoCD 19.3.0 (that is, when Chart.appVersion is 19.3.0). Users are encouraged to use the new property `agent.env.agentAutoRegisterEnvironments`.*

### 1.6.1

* [28d5416](https://github.com/kubernetes/charts/commit/28d5416):
  - Add sheroy to owners

### 1.6.0

* [7002dac](https://github.com/kubernetes/charts/commit/7002dac):
  - add option to specify init containers and restart policy for server and agent

### 1.5.13

* [223b59f](https://github.com/kubernetes/charts/commit/223b59f):
  - Fix typo in README.

### 1.5.12

* [72aa74f1](https://github.com/kubernetes/charts/commit/72aa74f1):
  - Removes the namespace list permission for the service account being created.

### 1.5.11

* [a8f4e6c9](https://github.com/kubernetes/charts/commit/a8f4e6c9):
  - Bump up GoCD app version to 18.12.0

### 1.5.10

* [87b3a755](https://github.com/kubernetes/charts/commit/87b3a755):
  - Allow the override of the preconfigure command

### 1.5.9

* [6547ba84](https://github.com/kubernetes/charts/commit/6547ba84):
  - Introduces the ability to configure agent service accounts

### 1.5.8

* [cee475aa](https://github.com/kubernetes/charts/commit/cee475aa):
  - Enable extra volume mounts without persistence

### 1.5.7

* [c663a531](https://github.com/kubernetes/charts/commit/c663a531):
  - Bump up GoCD app version to 18.11.0

### 1.5.6

* [32de4923](https://github.com/kubernetes/charts/commit/32de4923)
  - Deployment strategy value

### 1.5.5

* [22f3354](https://github.com/helm/charts/commit/22f3354):
  - Volume mount the config map to preconfigure the server even if persistence is disabled. ([#8579](https://github.com/helm/charts/issues/8579))

### 1.5.4

* [4018a215](https://github.com/kubernetes/charts/commit/4018a215):
  - Update README with link to "Intro to GoCD" guide

### 1.5.3

* [65fa6218](https://github.com/kubernetes/charts/commit/65fa6218):
  - Affinity setting in agent and server deployments
* [587d7a37](https://github.com/kubernetes/charts/commit/587d7a37):
  - Invalid nodeSelector reference for agent deployment

### 1.5.2

* [17fa5c8e](https://github.com/kubernetes/charts/commit/17fa5c8e): Fix agent kube resources typo.

### 1.5.1

* [b22b9d6](https://github.com/kubernetes/charts/commit/b22b9d6):
  - Use latest Kubernetes elastic agent plugin v2.0.0

### 1.5.0

* [1f8118b](https://github.com/kubernetes/charts/commit/1f8118b):
  - Bump up GoCD app version to 18.10.0

### 1.4.3

* [52120886](https://github.com/kubernetes/charts/commit/52120886): Add extra volumes and volumeMounts options on the server and agents

### 1.4.2

* [499fddf9](https://github.com/kubernetes/charts/commit/499fddf9): Add agent.env.extraEnvVars

### 1.4.1

* [15c77caf](https://github.com/kubernetes/charts/commit/15c77caf):
  - Bump up GoCD app version to 18.9.0

### 1.4.0

* [f5249551](https://github.com/kubernetes/charts/commit/f5249551):
  - Bump up GoCD app version to 18.8.0
  - Updated kubernetes elastic agent plugin version to 1.0.2
  - Updated post install script
       * From GoCD version 18.8.0 pipeline created using api is already in
         unpaused state

### 1.3.6

* [b7d596e](https://github.com/helm/charts/pull/7476/commits/b7d596e): Fixed role configuration instructions in README file.

### 1.3.5

* [eab7388](https://github.com/kubernetes/charts/commit/eab7388): Fix typo and whitespace in the README file.

### 1.3.4

* [57b201d](https://github.com/kubernetes/charts/commit/57b201d): Agent-only deployment should not create server-related k8s resources.

### 1.3.3

* [0c5eadd](https://github.com/kubernetes/charts/commit/0c5eadd): Enable use of hostAliases for agents

### 1.3.2

* [55d9cef](https://github.com/kubernetes/charts/commit/55d9cef): Add support for privileged mode, which is needed for DinD (Docker-in-Docker).
* [01df97f](https://github.com/kubernetes/charts/commit/01df97f): Enable privileged mode for GoCD agent deployment (if configured).

### 1.3.1

* [7b9d6c0](https://github.com/kubernetes/charts/commit/7b9d6c0): Enable use of hostAliases for server
* [273f042](https://github.com/kubernetes/charts/commit/273f042): Add documentation to hostAliases property
* [d21a32d](https://github.com/kubernetes/charts/commit/d21a32d): Add hostAliases property to README

### 1.3.0

* [750de42c](https://github.com/kubernetes/charts/commit/750de42c):  Add support for SSH keys on server and agent

### 1.2.0

* [514a1856](https://github.com/kubernetes/charts/commit/514a1856):  Bump up GoCD app version to 18.7.0

### 1.1.3

* [3df661cc](https://github.com/kubernetes/charts/commit/3df661cc):  Use the gocd-agent-docker-dind image of the tag same as of GoCD app version

### 1.1.2

* [ec6474b9](https://github.com/kubernetes/charts/commit/ec6474b9):  Fix heath check->health check (#6269)

### 1.1.1

* [ccd0a08d](https://github.com/kubernetes/charts/commit/ccd0a08d): Do not perform preconfigure_server script if server has already been configured

### 1.1.0

* [31990cd8](https://github.com/kubernetes/charts/commit/31990cd8): Support for ELB SSL using AWS ACM

### 1.0.9

* [3198a22c](https://github.com/kubernetes/charts/commit/3198a22c): Bump up application version to 18.6

### 1.0.8

* [4607974a](https://github.com/kubernetes/charts/commit/4607974a): Bump up application version to 18.5

### 1.0.7

* [0c66dbf](https://github.com/kubernetes/charts/commit/0c66dbf): Support TLS for ingress

### 1.0.6

* [98cead4](https://github.com/kubernetes/charts/commit/98cead4): Bump up application version to 18.3

### 1.0.5

* [8b205e0](https://github.com/kubernetes/charts/commit/8b205e0): Add a script to preconfigure the GoCD server using the `postStart` lifecycle hook.

### 1.0.4

* [7fa1860](https://github.com/kubernetes/charts/commit/7fa1860): Typo fix

### 1.0.3

* [c1eaaa1](https://github.com/kubernetes/charts/commit/c1eaaa1): README changes

### 1.0.2

* [ca90ee6](https://github.com/kubernetes/charts/commit/ca90ee6): fix typo: change recalim -> reclaim in README.

### 1.0.1

* [d9e850b](https://github.com/kubernetes/charts/commit/d9e850b): Changed kubernetes plugin version to v1.0.0

### 1.0.0

* [9323233](https://github.com/kubernetes/charts/commit/9325233): Moved the GoCD Helm chart to stable
