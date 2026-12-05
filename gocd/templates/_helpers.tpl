{{/* vim: set filetype=mustache: */}}
{{/*
Expand the name of the chart.
*/}}
{{- define "gocd.name" -}}
{{- default .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "gocd.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Chart name and version, as used by the helm.sh/chart label.
*/}}
{{- define "gocd.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Image tag for a GoCD server or agent image, defaulting to v<appVersion>. Takes a dict with:
- context: the root context
- image:   the image values, e.g. .Values.server.image
*/}}
{{- define "gocd.imageTag" -}}
{{- if .image.tag -}}
{{- .image.tag | toString -}}
{{- else -}}
v{{ .context.Chart.AppVersion }}
{{- end -}}
{{- end -}}

{{/*
Common labels for chart resources, including any `commonLabels`.
Usable from extraObjects (string form) as: {{ include "gocd.labels" . }}
*/}}
{{- define "gocd.labels" -}}
{{- include "gocd.labelsFor" (dict "context" .) -}}
{{- end -}}

{{/*
Labels for a resource, from a dict with:
- context:   the root context
- component: optional component name, e.g. server or agent
- pod:       true for pod templates; omits the chart version labels, so chart-only upgrades dont restart pods
- extra:     optional additional labels, e.g. .Values.server.pod.labels
Chart labels take precedence over extra labels, which take precedence over commonLabels.
*/}}
{{- define "gocd.labelsFor" -}}
{{- $labels := merge (include "gocd.chartLabels" . | fromYaml) (.extra | default dict) (.context.Values.commonLabels | default dict) -}}
{{- range $key, $value := $labels }}
{{- $_ := set $labels $key (toString $value) }}
{{- end }}
{{- toYaml $labels }}
{{- end -}}

{{/*
Labels set by the chart. Selectors deliberately use only the legacy app/release/component labels, as selectors are
immutable on existing workloads.
*/}}
{{- define "gocd.chartLabels" -}}
{{- $ctx := .context -}}
{{- $image := has .component (list "agent" "elastic-agent") | ternary $ctx.Values.agent.image $ctx.Values.server.image -}}
{{- $version := regexReplaceAll "[^-A-Za-z0-9_.]" (include "gocd.imageTag" (dict "context" $ctx "image" $image)) "-" | trunc 63 | trimAll "-_." -}}
app: {{ include "gocd.name" $ctx }}
release: {{ $ctx.Release.Name | quote }}
app.kubernetes.io/name: {{ include "gocd.name" $ctx }}
app.kubernetes.io/instance: {{ $ctx.Release.Name | quote }}
app.kubernetes.io/version: {{ $version | quote }}
{{- /* Elastic agent pods are created and managed by the Kubernetes elastic agent plugin, not Helm */}}
app.kubernetes.io/managed-by: {{ eq (toString .component) "elastic-agent" | ternary "cd.go.contrib.elasticagent.kubernetes" $ctx.Release.Service }}
{{- with .component }}
component: {{ . }}
app.kubernetes.io/component: {{ . }}
{{- end }}
{{- if not .pod }}
chart: {{ printf "%s-%s" $ctx.Chart.Name $ctx.Chart.Version | quote }}
heritage: {{ $ctx.Release.Service }}
helm.sh/chart: {{ include "gocd.chart" $ctx }}
{{- end }}
{{- end -}}

{{/*
Create the name of the service account to use
*/}}
{{- define "gocd.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
    {{ default (include "gocd.fullname" .) .Values.serviceAccount.name }}
{{- else -}}
    {{ default "default" .Values.serviceAccount.name }}
{{- end -}}
{{- end -}}

{{/*
Create the name of the service account to use for agents
*/}}
{{- define "gocd.agentServiceAccountName" -}}
{{- if .Values.agent.serviceAccount.reuseTopLevelServiceAccount -}}
    {{ template "gocd.serviceAccountName" . }}
{{- else -}}
    {{ default "default" .Values.agent.serviceAccount.name }}
{{- end -}}
{{- end -}}

{{/*
Pod configuration for the default elastic agent profile created by the preconfigure script. The pods are created by
the Kubernetes elastic agent plugin rather than Helm.
*/}}
{{- define "gocd.elasticAgentPodConfiguration" -}}
apiVersion: v1
kind: Pod
metadata:
  name: gocd-agent-{{ `{{ POD_POSTFIX }}` }}
  labels:
    {{- include "gocd.labelsFor" (dict "context" . "component" "elastic-agent" "pod" true) | nindent 4 }}
spec:
  serviceAccountName: {{ include "gocd.agentServiceAccountName" . | trim }}
  containers:
    - name: gocd-agent-container-{{ `{{ CONTAINER_POSTFIX }}` }}
      image: {{ .Values.agent.image.repository }}:{{ include "gocd.imageTag" (dict "context" . "image" .Values.agent.image) }}
{{- end -}}
