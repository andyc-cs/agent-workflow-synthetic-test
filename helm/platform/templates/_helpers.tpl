{{- define "platform.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Standard metadata labels. commonLabels are merged in here (the standard labels win on
conflicts) but never into platform.selectorLabels: selectors are immutable after creation.
*/}}
{{- define "platform.labels" -}}
{{- $standard := dict "app.kubernetes.io/name" (include "platform.name" .) "app.kubernetes.io/instance" .Release.Name "app.kubernetes.io/managed-by" .Release.Service -}}
{{- $labels := merge $standard (deepCopy (.Values.commonLabels | default dict)) -}}
{{- toYaml $labels -}}
{{- end -}}

{{- define "platform.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "platform.name" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end -}}

{{- define "platform.selectorLabels" -}}
app.kubernetes.io/name: {{ include "platform.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
