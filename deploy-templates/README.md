# tekton-resources

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 1.16.0](https://img.shields.io/badge/AppVersion-1.16.0-informational?style=flat-square)

A Helm chart for Kubernetes

**Homepage:** <https://github.com/epam/dsdp-tekton-resources>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| DEV Team |  |  |

## Source Code

* <https://github.com/epam/dsdp-tekton-resources>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| agent.alpine.image.name | string | `"tekton-alpine-agent"` |  |
| agent.alpine.image.version | string | `"0.1.0-SNAPSHOT.19"` |  |
| agent.java.image.name | string | `"tekton-java-agent"` |  |
| agent.java.image.version | string | `"0.1.0-SNAPSHOT.47"` |  |
| camelConfigsBucket.credentialsSecret | string | `"camel-configs"` |  |
| camelConfigsBucket.gatewayDeployment | string | `"integration-outbound-gateway"` | Deployment restarted after route sync so that it reloads its routes. |
| camelConfigsBucket.name | string | `"camel-configs"` |  |
| certificate.issuerName | string | `""` |  |
| certificate.kafka.enabled | bool | `false` |  |
| certificate.mongodb.enabled | bool | `false` |  |
| certificate.postgres.enabled | bool | `false` |  |
| clusterName | string | `"dev"` |  |
| dashboard.affinity | object | `{}` |  |
| dashboard.annotations."cluster-autoscaler.kubernetes.io/safe-to-evict" | string | `"false"` |  |
| dashboard.authPath | string | `"tekton/finishAuth"` |  |
| dashboard.basePath | string | `"tekton"` |  |
| dashboard.enabled | bool | `true` |  |
| dashboard.fullnameOverride | string | `""` |  |
| dashboard.image.digest | string | `"sha256:e8d29a97f0e0d0bc525692ab0a872f0c04cd8065806ae05c62757c441f4fcb82"` |  |
| dashboard.image.pullPolicy | string | `"IfNotPresent"` |  |
| dashboard.image.pullSecrets[0] | string | `"regcred"` |  |
| dashboard.image.repository | string | `"tektoncd/dashboard/dashboard-9623576a202fe86c8b7d1bc489905f86"` |  |
| dashboard.image.tag | string | `"v0.71.0"` |  |
| dashboard.ingress.annotations | object | `{}` |  |
| dashboard.ingress.enabled | bool | `false` |  |
| dashboard.ingress.hosts | list | `[]` |  |
| dashboard.nameOverride | string | `""` |  |
| dashboard.nodeSelector | object | `{}` |  |
| dashboard.pipelinesNamespace | string | `"tekton-pipelines"` |  |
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
| dashboard.triggersNamespace | string | `"tekton-pipelines"` |  |
| dashboard.version | string | `"v0.71.0"` |  |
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
| global.drdp.enabled | bool | `false` |  |
| global.gitProviders[0] | string | `"gerrit"` |  |
| global.gitProviders[1] | string | `"gitlab"` |  |
| global.imagePullSecrets | list | `[]` |  |
| global.imageRegistry | string | `""` |  |
| global.imageSpace | string | `""` |  |
| global.platform | string | `"kubernetes"` |  |
| global.region | string | `"global"` |  |
| global.regulationManagement.cleanupVersionCandidateDBsCronSchedule | string | `""` |  |
| imagePullSecrets[0] | string | `"regcred"` |  |
| kafka.image.repository | string | `"apache/kafka"` |  |
| kafka.image.tag | string | `"3.9.0"` |  |
| kafka.integrationSecretName | string | `"kafka-tls-jks"` |  |
| kafka.ssl.mountPath | string | `"/etc/kafka/certs"` |  |
| kafka.ssl.volumeItems[0].key | string | `"keystore.jks"` |  |
| kafka.ssl.volumeItems[0].path | string | `"keystore.jks"` |  |
| kafka.ssl.volumeItems[1].key | string | `"truststore.jks"` |  |
| kafka.ssl.volumeItems[1].path | string | `"truststore.jks"` |  |
| keycloak.clients.cicdDeployer.clientSecretName | string | `"keycloak-client-cicd-deployer-realm-admin-secret"` |  |
| keycloak.clients.cicdDeployer.name | string | `"cicd-deployer"` |  |
| keycloak.clients.externalTaskUser.clientSecretName | string | `"keycloak-client-external-task-user-realm-admin-secret"` |  |
| keycloak.clients.externalTaskUser.name | string | `"external-task-user"` |  |
| keycloak.host | string | `"keycloak.example.com"` |  |
| keycloak.realm | string | `"admin"` |  |
| keycloak.systemRealmRoleNames[0] | string | `"business-user"` |  |
| keycloak.systemRealmRoleNames[1] | string | `"business-user-has-stamp"` |  |
| keycloak.systemRealmRoleNames[2] | string | `"citizen"` |  |
| keycloak.systemRealmRoleNames[3] | string | `"natural-person"` |  |
| mongodb.image.repository | string | `"mongo"` |  |
| mongodb.image.tag | string | `"8.2.3"` |  |
| mongodb.integrationSecretName | string | `"mongodb-connection-details"` |  |
| mongodb.ssl.caFile | string | `"ca.crt"` |  |
| mongodb.ssl.certFile | string | `"client.crt"` |  |
| mongodb.ssl.enabled | bool | `false` |  |
| mongodb.ssl.keyFile | string | `"client.key"` |  |
| mongodb.ssl.mountPath | string | `"/etc/mongodb/certs"` |  |
| mongodb.ssl.volumeItems[0].key | string | `"cacert"` |  |
| mongodb.ssl.volumeItems[0].path | string | `"ca.crt"` |  |
| mongodb.ssl.volumeItems[1].key | string | `"cert"` |  |
| mongodb.ssl.volumeItems[1].path | string | `"client.crt"` |  |
| mongodb.ssl.volumeItems[2].key | string | `"key"` |  |
| mongodb.ssl.volumeItems[2].path | string | `"client.key"` |  |
| networkPolicy.enabled | bool | `true` |  |
| networkPolicy.extraIngressFrom | list | `[]` |  |
| pipelines.cleanup-strapi.failedJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup-strapi.numPipelineRunsToKeep | int | `3` |  |
| pipelines.cleanup-strapi.successfulJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup-version-candidates-data.failedJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup-version-candidates-data.numPipelineRunsToKeep | int | `3` |  |
| pipelines.cleanup-version-candidates-data.successfulJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup.failedJobsHistoryLimit | int | `1` |  |
| pipelines.cleanup.numPipelineRunsToKeep | int | `3` |  |
| pipelines.cleanup.rolloutRestartDeployments[0] | string | `"application-external-context-service"` |  |
| pipelines.cleanup.rolloutRestartDeployments[10] | string | `"user-settings-service-api"` |  |
| pipelines.cleanup.rolloutRestartDeployments[1] | string | `"bpms"` |  |
| pipelines.cleanup.rolloutRestartDeployments[2] | string | `"business-process-administration-portal"` |  |
| pipelines.cleanup.rolloutRestartDeployments[3] | string | `"ddm-notification-service"` |  |
| pipelines.cleanup.rolloutRestartDeployments[4] | string | `"integration-task-dispatcher"` |  |
| pipelines.cleanup.rolloutRestartDeployments[5] | string | `"integration-outbound-gateway"` |  |
| pipelines.cleanup.rolloutRestartDeployments[6] | string | `"excerpt-service-api"` |  |
| pipelines.cleanup.rolloutRestartDeployments[7] | string | `"form-schema-provider"` |  |
| pipelines.cleanup.rolloutRestartDeployments[8] | string | `"process-history-service-persistence"` |  |
| pipelines.cleanup.rolloutRestartDeployments[9] | string | `"registry-regulation-management"` |  |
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
| postgres.databases.audit.schemas[0] | string | `"public"` |  |
| postgres.databases.audit.tablesExcluded[0] | string | `"ddm_db_changelog"` |  |
| postgres.databases.audit.tablesExcluded[1] | string | `"ddm_db_changelog_lock"` |  |
| postgres.databases.camunda.schemas[0] | string | `"public"` |  |
| postgres.databases.camunda.tablesExcluded[0] | string | `"act_ge_property"` |  |
| postgres.databases.camunda.tablesExcluded[1] | string | `"act_ge_schema_log"` |  |
| postgres.databases.camunda.tablesExcluded[2] | string | `"ddm_db_changelog"` |  |
| postgres.databases.camunda.tablesExcluded[3] | string | `"ddm_db_changelog_lock"` |  |
| postgres.databases.digital_document.schemas[0] | string | `"public"` |  |
| postgres.databases.excerpt.schemas[0] | string | `"public"` |  |
| postgres.databases.excerpt.tablesExcluded[0] | string | `"ddm_db_changelog"` |  |
| postgres.databases.excerpt.tablesExcluded[1] | string | `"ddm_db_changelog_lock"` |  |
| postgres.databases.notifications.schemas[0] | string | `"public"` |  |
| postgres.databases.notifications.tablesExcluded[0] | string | `"ddm_db_changelog"` |  |
| postgres.databases.notifications.tablesExcluded[1] | string | `"ddm_db_changelog_lock"` |  |
| postgres.databases.process_history.schemas[0] | string | `"public"` |  |
| postgres.databases.process_history.tablesExcluded[0] | string | `"ddm_db_changelog"` |  |
| postgres.databases.process_history.tablesExcluded[1] | string | `"ddm_db_changelog_lock"` |  |
| postgres.databases.registry.schemas[0] | string | `"archive"` |  |
| postgres.databases.registry.schemas[1] | string | `"public"` |  |
| postgres.databases.registry.schemas[2] | string | `"registry"` |  |
| postgres.databases.registry.tablesExcluded[0] | string | `"ddm_db_changelog"` |  |
| postgres.databases.registry.tablesExcluded[1] | string | `"ddm_db_changelog_lock"` |  |
| postgres.databases.settings.schemas[0] | string | `"public"` |  |
| postgres.databases.settings.tablesExcluded[0] | string | `"ddm_db_changelog"` |  |
| postgres.databases.settings.tablesExcluded[1] | string | `"ddm_db_changelog_lock"` |  |
| postgres.drdpIntegrationSecretName | string | `"postgresql-drdp-connection-details"` |  |
| postgres.integrationSecretName | string | `"postgresql-connection-details"` |  |
| postgres.jdbcParams | string | `""` |  |
| postgres.ssl.caFile | string | `"ca.crt"` |  |
| postgres.ssl.certFile | string | `"client.crt"` |  |
| postgres.ssl.defaultMode | int | `288` |  |
| postgres.ssl.enabled | bool | `false` |  |
| postgres.ssl.keyFile | string | `"client.key"` |  |
| postgres.ssl.mountPath | string | `"/etc/postgresql/certs"` |  |
| postgres.ssl.sslmode | string | `"verify-ca"` |  |
| postgres.ssl.volumeItems[0].key | string | `"cacert"` |  |
| postgres.ssl.volumeItems[0].path | string | `"ca.crt"` |  |
| postgres.ssl.volumeItems[1].key | string | `"cert"` |  |
| postgres.ssl.volumeItems[1].path | string | `"client.crt"` |  |
| postgres.ssl.volumeItems[2].key | string | `"key"` |  |
| postgres.ssl.volumeItems[2].path | string | `"client.key"` |  |
| s3.bucketOverrides | object | `{}` |  |
| s3.buckets[0] | string | `"camel-configs"` |  |
| s3.buckets[1] | string | `"datafactory-ceph-bucket"` |  |
| s3.buckets[2] | string | `"excerpt-signature-bucket"` |  |
| s3.buckets[3] | string | `"file-ceph-bucket"` |  |
| s3.buckets[4] | string | `"file-excerpt-bucket"` |  |
| s3.buckets[5] | string | `"excerpt-templates"` |  |
| s3.buckets[6] | string | `"lowcode-file-storage"` |  |
| s3.buckets[7] | string | `"response-ceph-bucket"` |  |
| s3.buckets[8] | string | `"user-import"` |  |
| s3.buckets[9] | string | `"user-import-archive"` |  |
| s3.certificateAuthority.private | bool | `false` |  |
| s3.certificateAuthority.secret.key | string | `"cacert"` |  |
| s3.certificateAuthority.secret.mountPath | string | `"/etc/x509/s3"` |  |
| s3.certificateAuthority.secret.name | string | `"minio-certificates"` |  |
| s3.minioUrl | string | `"https://s3.example.com"` |  |
| sentinel.host | string | `"redis.example.com"` |  |
| sentinel.port | int | `26380` |  |
| serviceMonitor.enabled | bool | `false` |  |
| serviceMonitor.interval | string | `"30s"` |  |
| serviceMonitor.jobLabel | string | `"app"` |  |
| serviceMonitor.namespace | string | `"monitoring"` |  |
| serviceMonitor.scrapePath | string | `"/actuator/prometheus-text"` |  |
| strapi.postgres.database | string | `"strapi"` |  |
| strapi.s3.bucket | string | `"media-uploads"` |  |
| strapi.s3.credentialsSecret | string | `"media-uploads"` |  |