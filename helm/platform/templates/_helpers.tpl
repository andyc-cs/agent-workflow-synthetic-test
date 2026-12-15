{{- define "platform.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- /*
Standard metadata labels plus .Values.commonLabels. The chart's own labels take precedence on
key collisions. Never use this for selectors or pod template labels: see platform.selectorLabels.
*/ -}}
{{- define "platform.labels" -}}
{{- $standard := dict
      "app.kubernetes.io/name" (include "platform.name" .)
      "app.kubernetes.io/instance" .Release.Name
      "app.kubernetes.io/managed-by" .Release.Service -}}
{{- $labels := merge $standard (.Values.commonLabels | default dict | deepCopy) -}}
{{- toYaml $labels -}}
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
