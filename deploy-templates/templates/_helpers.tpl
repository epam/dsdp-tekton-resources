
{{- define "tekton-resources.certificate.kafkaSecretName" -}}
{{- printf "%s-client-tls-kafka" (include "tekton-resources.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "tekton-resources.certificate.postgresSecretName" -}}
{{- printf "%s-client-tls-postgres" (include "tekton-resources.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{- define "tekton-resources.certificate.mongodbSecretName" -}}
{{- printf "%s-client-tls-mongodb" (include "tekton-resources.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}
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
- {{ printf "%s%s%s" "https://" (include "admin-tools.hostname" .) "/admin/login" }}
{{- end }}

{{- define "keycloak.realm" }}
{{- printf "%s-%s" .Release.Namespace .Values.keycloak.realm }}
{{- end }}

{{- define "admin-tools.tektonDashboard.pipelineRun.url" }}
{{- printf "%s/%s/%s/%s" ( include "admin-tools.dashboardUrl" . ) "#/namespaces" .Release.Namespace "pipelineruns"}}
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

{{- define "s3.bucketName" -}}
{{- $cluster := .clusterName -}}
{{- $ns := .namespace -}}
{{- $bucket := .bucket -}}
{{- $overrides := .overrides | default dict -}}

{{- if hasKey $overrides $bucket -}}
{{- index $overrides $bucket -}}
{{- else -}}
{{- printf "%s-%s-%s" $cluster $ns $bucket -}}
{{- end -}}

{{- end -}}

{{- define "s3.caCertPath" -}}
{{- printf "%s/%s" .Values.s3.certificateAuthority.secret.mountPath .Values.s3.certificateAuthority.secret.key -}}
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

{{/*
PostgreSQL connection Secret used for the registry database.
When global.drdp.enabled=true the registry DB lives on the dedicated PostGIS
instance and must use drdpIntegrationSecretName; otherwise use the shared
integrationSecretName.
*/}}
{{- define "tekton-resources.postgres.registryIntegrationSecretName" -}}
{{- if .Values.global.drdp.enabled -}}
{{- .Values.postgres.drdpIntegrationSecretName -}}
{{- else -}}
{{- .Values.postgres.integrationSecretName -}}
{{- end -}}
{{- end }}

{{- define "tekton-resources.postgresql.cleanupTruncateDo" -}}
{{- $schema := .schema -}}
{{- $tablesExcluded := .tablesExcluded -}}
DO $cleanup$ DECLARE stmt text; BEGIN SELECT 'TRUNCATE TABLE ' || string_agg(format('%I.%I', schemaname, tablename), ', ' ORDER BY tablename) || ' CASCADE' INTO stmt FROM pg_tables WHERE schemaname = '{{ $schema }}'{{- if $tablesExcluded }} AND tablename NOT IN ({{- range $i, $t := $tablesExcluded }}{{- if $i }}, {{ end }}'{{ $t }}'{{- end }}){{- end }}; IF stmt IS NOT NULL THEN EXECUTE stmt; END IF; END $cleanup$;
{{- end }}

{{- define "eventlistener.host" }}
{{- printf "%s-%s-%s.%s" "el" .Values.gitServer.provider .Release.Namespace .Values.dnsWildcard }}
{{- end }}

{{- define "eventlistener.url" }}
{{- printf "%s%s" "https://" (include "eventlistener.host" .) }}
{{- end }}

{{/*
Secret-backed env vars for pipeline tasks, so steps never read secrets through
the Kubernetes API. Input: list of dicts {name, secret, keys[, optional]}.
Each key becomes env var <NAME>_<KEY> (upper case, "-" -> "_"), e.g.
{name: keycloak-cicd-deployer, keys: [clientSecret]} -> KEYCLOAK_CICD_DEPLOYER_CLIENTSECRET.
Not optional by default: a missing secret or key fails the TaskRun immediately
(CreateContainerConfigError). Set optional only where the script handles it.
Read values in scripts with `x=$(secret_value VAR)` inside xtrace_off/xtrace_restore.
*/}}
{{- define "tekton-resources.secretEnv" -}}
{{- range . }}
{{- $src := . }}
{{- range .keys }}
- name: {{ printf "%s_%s" ($src.name | replace "-" "_") . | upper }}
  valueFrom:
    secretKeyRef:
      name: {{ $src.secret | quote }}
      key: {{ . }}
      {{- if $src.optional }}
      optional: true
      {{- end }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Bash helpers that keep secrets out of `set -x` output (LOG_LEVEL=debug).
Wrap only the lines that assign or pass a secret:
  xtrace_off; token=$(...); xtrace_restore
Calls may nest; only the outermost xtrace_restore turns tracing back on.
*/}}
{{- define "bash.xtraceHelpers" -}}
XTRACE_DEPTH=0
XTRACE_WAS_ON=false
function xtrace_off() {
  if [[ "${XTRACE_DEPTH}" -eq 0 ]]; then
    XTRACE_WAS_ON=false
    if [[ $- == *x* ]]; then XTRACE_WAS_ON=true; fi
  fi
  set +x
  XTRACE_DEPTH=$((XTRACE_DEPTH + 1))
}
function xtrace_restore() {
  if [[ "${XTRACE_DEPTH}" -gt 0 ]]; then XTRACE_DEPTH=$((XTRACE_DEPTH - 1)); fi
  if [[ "${XTRACE_DEPTH}" -eq 0 && "${XTRACE_WAS_ON}" == true ]]; then set -x; fi
}
# Prints the value of the named env var (indirect, never on a command line);
# $(secret_value VAR) strips trailing newlines like the former kubectl reads did.
function secret_value() {
  printf '%s' "${!1}"
}
{{- end }}

{{/*
Bash helper that runs curl with secret options read from stdin (`curl -K -`),
so tokens and client secrets never appear in the process list (ps, /proc/<pid>/cmdline).
Usage: curl_secret <option> <value> [<option> <value> ...] -- <regular curl args>
  curl_secret header "X-Access-Token: ${token}" -- --silent --url "${url}"
  curl_secret data "client_secret=${secret}" -- --request POST --url "${url}"
Callers must not use stdin for anything else (no `--data @-`).
Still wrap the call in xtrace_off/xtrace_restore: the function call itself is traced.
*/}}
{{- define "bash.curlSecretHelper" -}}
function curl_secret() {
  local config="" option value
  while [[ $# -gt 0 && "$1" != "--" ]]; do
    option="$1"
    value="$2"
    shift 2
    value="${value//\\/\\\\}"
    value="${value//\"/\\\"}"
    config+="${option} = \"${value}\""$'\n'
  done
  shift
  printf '%s' "${config}" | curl -K - "$@"
}
{{- end }}
