
{{- define "tekton-resources.chart" }}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "tekton-resources.name" }}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}


{{- define "tekton-dashboard.name" }}
{{- default .Chart.Name .Values.dashboard.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "tekton-resources.labels" }}
app: {{ include "tekton-resources.chart" . }}
helm.sh/chart: {{ include "tekton-resources.chart" . }}
{{ include "tekton-resources.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "tekton-resources.selectorLabels" }}
app.kubernetes.io/name: {{ include "tekton-resources.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define  "tekton-dashboard.labels" }}
app: "tekton-dashboard"
helm.sh/chart: {{ include "tekton-resources.chart" . }}
{{ include "tekton-dashboard.selectorLabels" . }}
app.kubernetes.io/version: {{ .Values.dashboard.version | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define  "tekton-dashboard.selectorLabels" }}
app.kubernetes.io/name: "tekton-dashboard"
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "tekton-dashboard.serviceAccountName" -}}
{{- if .Values.dashboard.serviceAccount.create }}
{{- default "tekton-dashboard" .Values.dashboard.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.dashboard.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "hostnameSuffix" }}
{{- printf "%s.%s" .Release.Namespace .Values.dnsWildcard }}
{{- end }}

{{- define "admin-tools.hostname" }}
{{- printf "admin-tools-%s" (include "hostnameSuffix" .) }}
{{- end }}

{{- define "admin-tools.dashboardUrl" }}
{{- printf "%s%s/%s" "https://" (include "admin-tools.hostname" .) .Values.dashboard.basePath }}
{{- end }}

{{- define  "admin-tools.redirectUris" }}
- {{ printf "%s%s/%s" "https://" (include "admin-tools.hostname" .) .Values.dashboard.authPath }}
- {{ printf "%s%s/%s" "http://" (include "admin-tools.hostname" .) .Values.dashboard.authPath }}
{{- end }}

{{- define "keycloak.realm" }}
{{- printf "%s-%s" .Release.Namespace .Values.keycloak.realm }}
{{- end }}

{{- define "admin-tools.tektonDashboard.pipelineRun.url" }}
{{- printf "%s%s/%s/%s" ( include "admin-tools.dashboardUrl" . ) "#/namespaces" .Release.Namespace "pipelineruns"}}
{{- end }}


{{- define "pipeline.agent.alpine" }}
{{- default "docker.io" .Values.global.imageRegistry }}/{{ default "ci" .Values.global.imageSpace }}/{{ .Values.agent.alpine.image.name }}:{{ .Values.agent.alpine.image.version }}
{{- end }}

{{- define "pipeline.agent.java" }}
{{- default "docker.io" .Values.global.imageRegistry }}/{{ default "ci" .Values.global.imageSpace }}/{{ .Values.agent.java.image.name }}:{{ .Values.agent.java.image.version }}
{{- end }}

{{- define "keycloak.url" }}
{{- printf "%s%s" "https://" .Values.keycloak.host }}
{{- end }}

{{- define "s3.bucketName" }}
{{- if .Values.excerptTemplatesBucket.nameOverride }}
{{- .Values.excerptTemplatesBucket.nameOverride }}
{{- else }}
{{- printf "%s-%s-%s" .Values.clusterName .Release.Namespace .Values.excerptTemplatesBucket.name }}
{{- end }}
{{- end }}

{{- define "s3.caCertPath" -}}
{{- printf "%s/%s" .Values.s3.caSecret.mountPath .Values.s3.caSecret.key -}}
{{- end }}

{{- define "s3.endpoint" }}
{{- $protocol := ternary "https" "http" .Values.s3.tls }}
{{- $s3BaseUrl := printf "%s://%s" $protocol .Values.s3.host }}
{{- if .Values.s3.port }}
{{- printf "%s:%v" $s3BaseUrl .Values.s3.port }}
{{- else }}
{{- $s3BaseUrl }}
{{- end }}
{{- end }}

{{- define "tekton-resources.excerptDatabaseMame" }}
{{- if .Values.excerptDbName }}
{{- printf "%s" .Values.excerptDbName }}
{{- else }}
{{- $normalizeClusterName := replace "-" "_" .Values.clusterName }}
{{- $normalizeNamespace := replace "-" "_" .Release.Namespace }}
{{- printf "%s_%s_%s" $normalizeClusterName $normalizeNamespace "excerpt" }}
{{- end }}
{{- end }}

{{- define "eventlistener.host" }}
{{- printf "%s-%s-%s.%s" "el" .Values.gitServer.provider .Release.Namespace .Values.dnsWildcard }}
{{- end }}

{{- define "eventlistener.url" }}
{{- printf "%s%s" "https://" (include "eventlistener.host" .) }}
{{- end }}
