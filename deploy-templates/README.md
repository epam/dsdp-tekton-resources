# tekton-resources

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 1.16.0](https://img.shields.io/badge/AppVersion-1.16.0-informational?style=flat-square)

A Helm chart for Kubernetes

**Homepage:** <https://gitbud.epam.com/mdtu-ddm/devops/tekton-resources>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| PST Team |  |  |

## Source Code

* <https://gitbud.epam.com/mdtu-ddm/devops/tekton-resources>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| agent.alpine.image.name | string | `"tekton-alpine-agent"` |  |
| agent.alpine.image.version | string | `"0.1.0-SNAPSHOT.10"` |  |
| agent.java.image.name | string | `"tekton-java-agent"` |  |
| agent.java.image.version | string | `"0.1.0-SNAPSHOT.19"` |  |
| clusterName | string | `"dev"` |  |
| dashboard.affinity | object | `{}` |  |
| dashboard.annotations."cluster-autoscaler.kubernetes.io/safe-to-evict" | string | `"false"` |  |
| dashboard.authPath | string | `"tekton/finishAuth"` |  |
| dashboard.basePath | string | `"tekton"` |  |
| dashboard.enabled | bool | `true` |  |
| dashboard.fullnameOverride | string | `""` |  |
| dashboard.image.pullPolicy | string | `"IfNotPresent"` |  |
| dashboard.image.pullSecrets[0] | string | `"regcred"` |  |
| dashboard.image.repository | string | `"tektoncd/dashboard/dashboard-9623576a202fe86c8b7d1bc489905f86"` |  |
| dashboard.image.tag | string | `"v0.61.0@sha256:32c8bb482129b42c5b09a29b34140aed53dc3ade1d7e24fef7a194075d1c87c7"` |  |
| dashboard.ingress.annotations | object | `{}` |  |
| dashboard.ingress.enabled | bool | `false` |  |
| dashboard.ingress.hosts | list | `[]` |  |
| dashboard.nameOverride | string | `""` |  |
| dashboard.nodeSelector | object | `{}` |  |
| dashboard.rbac.create | bool | `true` |  |
| dashboard.rbac.serviceAccountName | string | `nil` |  |
| dashboard.readOnly | bool | `false` |  |
| dashboard.resources | object | `{}` |  |
| dashboard.securityContext | object | `{}` |  |
| dashboard.service.annotations | object | `{}` |  |
| dashboard.service.port | int | `9097` |  |
| dashboard.service.portName | string | `"http"` |  |
| dashboard.service.type | string | `"ClusterIP"` |  |
| dashboard.serviceAccount.create | bool | `true` |  |
| dashboard.tolerations | list | `[]` |  |
| dashboard.version | string | `"v0.61.0"` |  |
| dataServices[0] | string | `"bp-webservice-gateway"` |  |
| dataServices[1] | string | `"registry-model"` |  |
| dataServices[2] | string | `"registry-rest-api"` |  |
| dataServices[3] | string | `"registry-soap-api"` |  |
| dnsWildcard | string | `"example.com"` |  |
| excerptDbName | string | `nil` |  |
| excerptTemplatesBucket.name | string | `"excerpt-templates"` |  |
| excerptTemplatesBucket.nameOverride | string | `""` |  |
| extensions | list | `[]` |  |
| gitServer.eventListener.affinity | object | `{}` | Affinity for EventListener pod assignment |
| gitServer.eventListener.enabled | bool | `true` | Enable EventListener |
| gitServer.eventListener.ingress.annotations | object | `{}` | Ingress annotations |
| gitServer.eventListener.ingress.enabled | bool | `true` | Enable ingress controller resource |
| gitServer.eventListener.ingress.tls | list | `[]` | Ingress TLS configuration |
| gitServer.eventListener.nodeSelector | object | `{}` | Node labels for EventListener pod assignment |
| gitServer.eventListener.resources | object | `{"limits":{"cpu":"500m","memory":"128Mi"},"requests":{"cpu":"50m","memory":"64Mi"}}` | EventListener resources |
| gitServer.eventListener.tolerations | list | `[]` | Tolerations for EventListener pod assignment |
| gitServer.host | string | `"gitlab.com"` |  |
| gitServer.provider | string | `"gitlab"` |  |
| gitServer.webhook.create | bool | `true` |  |
| gitServer.webhook.skipWebhookSSLVerification | bool | `false` |  |
| global.clusterVersion | string | `"4.10.0"` |  |
| global.deploymentMode | string | `"development"` |  |
| global.gitProviders[0] | string | `"gerrit"` |  |
| global.gitProviders[1] | string | `"gitlab"` |  |
| global.imagePullSecrets | list | `[]` |  |
| global.imageRegistry | string | `""` |  |
| global.imageSpace | string | `""` |  |
| global.platform | string | `"kubernetes"` |  |
| global.region | string | `"global"` |  |
| global.regulationManagement.cleanupVersionCandidateDBsCronSchedule | string | `""` |  |
| imagePullSecrets[0] | string | `"regcred"` |  |
| keycloak.host | string | `"keycloak.example.com"` |  |
| keycloak.realm | string | `"admin"` |  |
| pipelines.cleanup-version-candidates-data.failedJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup-version-candidates-data.numPipelineRunsToKeep | int | `3` |  |
| pipelines.cleanup-version-candidates-data.successfulJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup.failedJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup.numPipelineRunsToKeep | int | `3` |  |
| pipelines.cleanup.successfulJobsHistoryLimit | int | `1` |  |
| pipelines.history-excerptor.failedJobsHistoryLimit | int | `1` |  |
| pipelines.history-excerptor.numPipelineRunsToKeep | int | `3` |  |
| pipelines.history-excerptor.successfulJobsHistoryLimit | int | `1` |  |
| pipelines.registry-regulations-build.failedJobsHistoryLimit | int | `1` |  |
| pipelines.registry-regulations-build.numPipelineRunsToKeep | int | `3` |  |
| pipelines.registry-regulations-build.successfulJobsHistoryLimit | int | `1` |  |
| pipelines.registry-regulations-code-review.failedJobsHistoryLimit | int | `1` |  |
| pipelines.registry-regulations-code-review.numPipelineRunsToKeep | int | `3` |  |
| pipelines.registry-regulations-code-review.successfulJobsHistoryLimit | int | `1` |  |
| postgres.appSecretName | string | `"postgresql-app-secrets"` |  |
| postgres.integrationSecretName | string | `"postgresql-connection-details"` |  |
| postgres.jdbcParams | string | `""` |  |
| postgres.ssl.enabled | bool | `false` |  |
| postgres.ssl.mountPath | string | `"/etc/db-ssl"` |  |
| s3.caSecret.key | string | `"cacert"` |  |
| s3.caSecret.mountPath | string | `"/etc/x509/s3"` |  |
| s3.caSecret.name | string | `""` |  |
| s3.host | string | `"s3.example.com"` |  |
| s3.port | string | `"80"` |  |
| s3.tls | bool | `false` |  |
| serviceMonitor.enabled | bool | `false` |  |
| serviceMonitor.interval | string | `"30s"` |  |
| serviceMonitor.jobLabel | string | `"app"` |  |
| serviceMonitor.namespace | string | `"monitoring"` |  |
| serviceMonitor.scrapePath | string | `"/actuator/prometheus-text"` |  |