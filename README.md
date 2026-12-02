# DSDP Tekton Resources

This repository contains the Helm chart for Tekton resources used by the Digital Services and Data Platform (DSDP). The chart renders tasks and pipelines for registry regulations, along with provider-specific workflows such as content import and export, image builds, and cleanup. It also defines supporting trigger and access-control resources.

## Find your way around

- [Chart configuration](deploy-templates/README.md) lists the Helm values and their defaults.
- [Pipelines](deploy-templates/templates/pipelines/) define the workflow steps and task dependencies.
- [Tasks](deploy-templates/templates/tasks/) define the commands each workflow runs.
- [Values](deploy-templates/values.yaml) contain the default Git provider, image, and service settings.

## Render and review

Use Helm 3 from the repository root. Rendering works locally without a Kubernetes cluster.

```sh
helm lint ./deploy-templates
helm template dsdp-tekton-resources ./deploy-templates --namespace dsdp
```

The default Git provider is GitLab. To review the Gerrit workflow, add `--set gitServer.provider=gerrit` to the render command.

For a deployment, install compatible Tekton Pipelines and any required Tekton Triggers resources in the target cluster first. Put environment settings in a separate values file and pass it to Helm with `-f`. Set the Git provider and host, task images and registry access, and the Kubernetes Secret references required by the workflows you enable.

The GitLab Camel configuration task uses `camelConfigsBucket.gatewayDeployment` to select the deployment restarted after route synchronization. It defaults to `integration-outbound-gateway`. The cleanup pipeline uses the separate `pipelines.cleanup.rolloutRestartDeployments` list.

## License

Licensed under the [Apache License, Version 2.0](LICENSE.txt).
