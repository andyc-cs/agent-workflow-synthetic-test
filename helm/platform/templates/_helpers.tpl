{{- define "platform.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Namespace every object is rendered into: .Values.namespaceOverride, or the release namespace
when that is empty. All objects share it, so the ServiceAccount stays bindable by the Deployment.
*/}}
{{- define "platform.namespace" -}}
{{- default .Release.Namespace .Values.namespaceOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Standard metadata labels plus .Values.commonLabels. The chart's own labels take precedence on
key collisions. Never use these for selectors or pod template labels: selectors are immutable.
*/}}
{{- define "platform.labels" -}}
{{- $standard := dict "app.kubernetes.io/name" (include "platform.name" .) "app.kubernetes.io/instance" .Release.Name "app.kubernetes.io/managed-by" .Release.Service -}}
{{- $common := .Values.commonLabels | default dict -}}
{{- toYaml (merge $standard $common) -}}
{{- end -}}

{{- define "platform.selectorLabels" -}}
app.kubernetes.io/name: {{ include "platform.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "platform.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "platform.name" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end -}}
