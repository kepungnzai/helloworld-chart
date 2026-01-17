{{- define "my-configmap.name" -}}
{{- .Chart.Name -}}
{{- end }}

{{- define "my-configmap.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name -}}
{{- end }}

{{- define "my-configmap.labels" -}}
app.kubernetes.io/name: {{ include "my-configmap.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
