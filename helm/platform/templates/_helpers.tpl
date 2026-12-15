{{- define "platform.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Standard metadata labels plus .Values.commonLabels. Standard labels take precedence.
Never use this for selectors or pod template labels: selectors are immutable.
*/}}
{{- define "platform.labels" -}}
{{- $standard := dict "app.kubernetes.io/name" (include "platform.name" .) "app.kubernetes.io/instance" .Release.Name "app.kubernetes.io/managed-by" .Release.Service -}}
{{- toYaml (merge $standard (.Values.commonLabels | default dict)) -}}
{{- end -}}

{{- define "platform.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "platform.name" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end -}}

{{/*
Namespace for the workload identity. The release namespace, except that the Kubernetes
"default" namespace is never used for it; the chart's name is used instead.
*/}}
{{- define "platform.identityNamespace" -}}
{{- if and .Release.Namespace (ne .Release.Namespace "default") -}}
{{- .Release.Namespace -}}
{{- else -}}
{{- include "platform.name" . -}}
{{- end -}}
{{- end -}}

{{- define "platform.selectorLabels" -}}
app.kubernetes.io/name: {{ include "platform.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
