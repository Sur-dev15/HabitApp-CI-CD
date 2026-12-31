{{- define "habitapp.name" -}}
{{- .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "habitapp.fullname" -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "habitapp.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- include "habitapp.fullname" . }}
{{- else }}
default
{{- end }}
{{- end }}
