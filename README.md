# Helm chart for Home Assistant

![Latest Released Version](https://img.shields.io/github/v/tag/pajikos/home-assistant-helm-chart?sort=semver)
![Helm Chart Release](https://github.com/pajikos/home-assistant-helm-chart/actions/workflows/build-helm-chart-release.yaml/badge.svg)
![Auto-update latest HA version](https://github.com/pajikos/home-assistant-helm-chart/actions/workflows/check_ha_release.yml/badge.svg)
![Chart Downloads](https://img.shields.io/endpoint?url=https%3A%2F%2Fpajikos.github.io%2Fhome-assistant-helm-chart%2Fstats%2Fdownloads-badge.json)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/helm-hass)](https://artifacthub.io/packages/search?repo=helm-hass)

## Introduction

This chart bootstraps a [Home Assistant](https://home-assistant.io) deployment on a [Kubernetes](http://kubernetes.io) cluster using the [Helm](https://helm.sh) package manager.

It is updated **automatically** with each new release of Home Assistant, ensuring you always have access to the latest features and improvements.

## Features

- **Automatic Updates**: The chart is updated with each new release of Home Assistant.
- **Flexibility**: Extensive configuration options to tailor Home Assistant to your needs.
- **Addons Support**: Extend Home Assistant's functionality with supported addons, such as code-server.

## Quick Start

To deploy Home Assistant using this Helm chart, follow these steps:

```console
$ helm repo add pajikos http://pajikos.github.io/home-assistant-helm-chart/
$ helm repo update
$ helm install home-assistant pajikos/home-assistant
```

The chart is also published as an OCI artifact to GitHub Container Registry, so it can be installed without adding a repository:

```console
$ helm install home-assistant oci://ghcr.io/pajikos/charts/home-assistant
```

Add `--version <chart version>` to either command to pin a specific release.

This will deploy Home Assistant with the default configuration. See the [Configuration](#configuration) section for details on customizing the deployment.


> **Tip**: List all releases using `helm list`

## Uninstalling the Chart

To uninstall/delete the `home-assistant` deployment:

```console
$ helm delete home-assistant
```

The command removes all the Kubernetes components associated with the chart and deletes the release.

## Configuration

The following table lists the configurable parameters of the Home Assistant chart and their default values.

# Home Assistant Helm Chart

This document provides detailed configuration options for the Home Assistant Helm chart.

| Parameter | Description | Default |
| --------- | ----------- | ------- |
| `namespaceOverride` | Override the namespace | `.Release.Namespace` |
| `replicaCount` | Number of replicas for the deployment | `1` |
| `image.repository` | Repository for the Home Assistant image | `ghcr.io/home-assistant/home-assistant` |
| `image.pullPolicy` | Image pull policy | `IfNotPresent` |
| `image.tag` | Overrides the image tag (default is the chart appVersion) | `""` |
| `image.imagePullSecrets` | List of imagePullSecrets for private image repositories | `[]` |
| `nameOverride` | Override the default name of the Helm chart | `""` |
| `fullnameOverride` | Override the default full name of the Helm chart | `""` |
| `serviceAccount.create` | Specifies whether a service account should be created | `true` |
| `serviceAccount.annotations` | Annotations to add to the service account | `{}` |
| `serviceAccount.name` | The name of the service account to use | `""` |
| `commonLabels` | Labels to add to all resources | `{}` |
| `podAnnotations` | Annotations to add to the pod | `{}` |
| `controller.type` | Type of controller to use: StatefulSet or Deployment | `StatefulSet` |
| `controller.labels` | Labels to add to the controller | `{}` |
| `controller.revisionHistoryLimit` | Number of old ReplicaSets (Deployment) or ControllerRevisions (StatefulSet) to keep for rollbacks. Unset keeps the Kubernetes default of 10 | `nil` |
| `statefulSetAnnotations` | Annotations to add to the StatefulSet | `{}` |
| `deploymentAnnotations` | Annotations to add to the Deployment | `{}` |
| `podSecurityContext` | Pod security context settings | `{}` |
| `env` | Environment variables | `[]` |
| `envFrom` | Use environment variables from ConfigMaps or Secrets | `[]` |
| `hostNetwork` | Specifies if the containers should be started in `hostNetwork` mode. | `false` |
| `dnsPolicy` | Specifies the [`dnsPolicy`](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy) for the pod. | `false` |
| `hostPort.enabled` | Enable 'hostPort' or not | `false` |
| `hostPort.port` | Port number | `8123` |
| `dnsConfig` | Override the default dnsConfig and set your own nameservers or ndots, among other options | `{}` |
| `service.type` | Service type (ClusterIP, NodePort, LoadBalancer, or ExternalName) | `ClusterIP` |
| service.nodePort | Sets a fixed NodePort (30000-32767). Only used when service.type is NodePort. | nil |
| `service.port` | Service port | `8080` |
| `service.annotations` | Annotations to add to the service | `{}` |
| `serviceMonitor.namespace` | Namespace for the ServiceMonitor; defaults to `namespaceOverride` or the Helm release namespace | `""` (Home Assistant namespace) |
| `serviceMonitor.requiresAuth` | Require authentication for the Home Assistant Prometheus endpoint; set to `false` to disable it | `true` |
| `ingress.enabled` | Enable ingress for Home Assistant | `false` |
| `ingress.external` | Enable external ingress (cannot be true when ingress.enabled is true) | `false` |
| `additionalIngresses` | List of additional ingress configurations | `[]` |
| `httpRoute.enabled` | Enable Gateway API HTTPRoute for Home Assistant | `false` |
| `httpRoute.parentRefs` | Parent Gateways the HTTPRoute attaches to | `[]` |
| `httpRoute.hostnames` | Hostnames matched by the HTTPRoute | `[]` |
| `httpRoute.matches` | Route match rules (defaults to a PathPrefix `/` match) | `[]` |
| `httpRoute.filters` | Filters applied to the HTTPRoute rule (e.g. header modifiers) | `[]` |
| `resources` | Resource settings for the container | `{}` |
| `nodeSelector` | Node selector settings for scheduling the pod on specific nodes | `{}` |
| `tolerations` | Tolerations settings for scheduling the pod based on node taints | `[]` |
| `affinity` | Affinity settings for controlling pod scheduling | `{}` |
| `priorityClassName` | Priority class name for Home Assistant pods | `""` |
| `networkPolicy.cilium.egress` | Cilium network policy egress https://docs.cilium.io/en/stable/security/policy/ | `[]` |
| `networkPolicy.cilium.enableDefaultDeny` | Cilium enableDefaultDeny parameter (requires Cilium >= 1.16) | `{}` |
| `networkPolicy.cilium.ingress` | Cilium network policy ingress https://docs.cilium.io/en/stable/security/policy/ | `[{"toPorts":[{"ports":[{"port":"http"}]}]}]` |
| `networkPolicy.egress` | Kubernetes egress spec https://kubernetes.io/docs/concepts/services-networking/network-policies/ | `[]` |
| `networkPolicy.enabled` | Enable network policy management | `false` |
| `networkPolicy.flavor` | Network policy mode in kubernetes, cilium | `kubernetes` |
| `networkPolicy.ingress` | Kubernetes ingress spec https://kubernetes.io/docs/concepts/services-networking/network-policies/ | `[{"ports":[{"port":"http","protocol":"TCP"}]}]` |
| `networkPolicy.policyTypes` | Kubernetes enforce policyTypes instead of default inferred one https://kubernetes.io/docs/concepts/services-networking/network-policies/ | `[]` |
| `persistence.enabled` | Enables the creation of a Persistent Volume Claim (PVC) for Home Assistant. | `false` |
| `persistence.accessMode` | The access mode of the PVC. | `ReadWriteOnce` |
| `persistence.size` | The size of the PVC to create. | `5Gi` |
| `persistence.storageClass` | The storage class to use for the PVC. If empty, the default storage class is used. | `""` |
| `persistence.existingVolume` | The name of an existing Persistent Volume to bind to when using StatefulSet. This bypasses dynamic provisioning. | `""` |
| `persistence.existingClaim` | The name of an existing PVC to use when using Deployment. | `""` |
| `persistence.matchLabels` | Label selectors to apply when binding to an existing Persistent Volume. | `{}` |
| `persistence.matchExpressions` | Expression selectors to apply when binding to an existing Persistent Volume. | `{}` |
| `persistence.annotations` | Annotations to add to the PVC. | `{}` |
| `additionalVolumes` | Additional volumes to be mounted in the home assistant container | `[]` |
| `additionalMounts` | Additional volume mounts to be mounted in the home assistant container | `[]` |
| `initContainers` | List of initialization containers | `[]` |
| `configuration.enabled` | Enable or disable the configuration setup for Home Assistant | `false` |
| `configuration.forceInit` | Force init will merge the current configuration file with the default configuration on every start | `false` |
| `configuration.trusted_proxies` | List of trusted proxies in CIDR notation | `["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16", "127.0.0.0/8"]` |
| `configuration.templateConfig` | Template for the `configuration.yaml` file | See Advanced Configuration |
| `configuration.initScript` | Init script for Home Assistant initialization | See values.yaml for the complete configuration options  |
| `configuration.initContainer` | Configuration for the init container | See values.yaml for the complete configuration options |
| `addons.codeserver.enabled` | Enable or disable the code-server addon | `false` |
| `addons.codeserver.resources` | Resource settings for the code-server container | `{}` |
| `addons.codeserver.image.repository` | Repository for the code-server image | `ghcr.io/coder/code-server` |
| `addons.codeserver.image.pullPolicy` | Image pull policy for the code-server image | `IfNotPresent` |
| `addons.codeserver.image.tag` | Tag for the code-server image | `latest released version, automatically updated` |
| `addons.codeserver.auth.enabled` | Enable or disable authentication for the code-server addon | `false` |
| `addons.codeserver.auth.existingSecret` | Existing secret containing the password (key: `password`) | `""` |
| `addons.codeserver.auth.password` | Password for code-server (only used if existingSecret is not set) | `""` |
| `addons.codeserver.service.type` | Service type for the code-server addon | `ClusterIP` |
| `addons.codeserver.service.port` | Service port for the code-server addon | `12321` |
| `addons.codeserver.ingress.enabled` | Enable or disable the ingress for the code-server addon | `false` |
| `addons.codeserver.ingress.hosts` | Hosts for the code-server addon | `[]` |
| `addons.codeserver.ingress.tls` | TLS settings for the code-server addon | `[]` |
| `addons.codeserver.ingress.annotations` | Annotations for the code-server addon | `{}` |

## Controller Type

This chart supports two types of controllers for deploying Home Assistant:

1. `StatefulSet` (default): Recommended for production use, especially when persistence is enabled. StatefulSets provide stable network identities and persistent storage that survives pod rescheduling.

2. `Deployment`: Simpler controller type that might be preferred in some scenarios. When using a Deployment with persistence enabled, a separate PVC is created instead of using volumeClaimTemplates.

To specify the controller type, set the `controller.type` value:

```yaml
controller:
  type: StatefulSet  # or Deployment
```

Every change to the pod template, such as an image bump, creates a new revision of the controller (a ReplicaSet for a Deployment, a ControllerRevision for a StatefulSet). Kubernetes keeps the last 10 by default. If you run the chart through a GitOps tool such as ArgoCD, these old revisions show up in the application tree; set `controller.revisionHistoryLimit` to keep fewer of them:

```yaml
controller:
  revisionHistoryLimit: 3
```

## Persistence

The default configuration of this chart uses an `emptyDir` volume for persistence, which means that data is lost when the pod is removed. To enable persistent storage that survives pod restarts and redeployments, you can configure the chart to use a Persistent Volume Claim (PVC).

### Enabling Persistence

To enable persistence, set `persistence.enabled` to `true`. You can also specify the desired `accessMode` and `size` for the PVC. By default, the `accessMode` is set to `ReadWriteOnce`, and there is no default storage class (`storageClass: ""`), meaning the cluster's default storage class will be used.

```yaml
persistence:
  enabled: true
  accessMode: ReadWriteOnce
  size: 5Gi
  storageClass: ""
```

### Using an Existing Volume or PVC

Depending on the controller type you're using, you can either bind to an existing Persistent Volume (PV) or use an existing Persistent Volume Claim (PVC):

#### With StatefulSet (default)

If you already have a Persistent Volume (PV) that you wish to use with a StatefulSet, you can specify the name of this existing volume in the `persistence.existingVolume` field. This will direct the chart to use the specified PV, bypassing dynamic volume provisioning.

```yaml
controller:
  type: StatefulSet
persistence:
  enabled: true
  existingVolume: "my-existing-volume"
```

#### With Deployment

If you're using a Deployment and already have a PVC that you wish to use, you can specify the name of this existing claim in the `persistence.existingClaim` field:

```yaml
controller:
  type: Deployment
persistence:
  enabled: true
  existingClaim: "my-existing-pvc"
```

Alternatively, if you want to bind to a specific PV with a Deployment, you can create a new PVC that binds to the PV by setting `persistence.existingVolume`:

```yaml
controller:
  type: Deployment
persistence:
  enabled: true
  existingVolume: "my-existing-volume"
```

When using an existing volume or claim, ensure that the `accessMode` and `size` specified in the chart values match the capabilities and capacity of the existing PV/PVC.

### Selectors

You can further refine the selection of an existing PV using `matchLabels` or `matchExpressions` under the `persistence` section. These selectors will be used to match the existing PVs based on their labels.

```yaml
persistence:
  enabled: true
  matchLabels:
    type: fast-ssd
  matchExpressions:
    - key: "failure-domain.beta.kubernetes.io/zone"
      operator: "In"
      values: ["us-west-1a"]
```

### PVC Annotations

You can add annotations to the PVC by specifying them in the `persistence.annotations` field. This is useful for backup solutions like k8up that use annotations to identify resources for backup.

```yaml
persistence:
  enabled: true
  annotations:
    k8up.io/backup: "true"
    another-annotation: "value"
```

> **Note**: When specifying an `existingVolume`, ensure that the PV is not already bound to another PVC, as a PV can only be bound to a single PVC at a time.

## Ingress

The chart provides two mutually exclusive ways to configure ingress:

1. `ingress.enabled`: Traditional Kubernetes ingress configuration
2. `ingress.external`: For scenarios where the ingress is managed externally

Note: These two options cannot be enabled simultaneously. Attempting to set both to `true` will result in a validation error.

Example configuration:

```yaml
ingress:
  enabled: true   # Traditional ingress
  external: false # External ingress
```

In addition, you can specify the `ingress.hosts` and `ingress.tls` values. The default values are `[]` and `[]` respectively.
The second option is to set `service.type` to `NodePort` or `LoadBalancer` (when ingress is not available in your cluster)

### Additional Ingresses

For advanced use cases, you can define multiple additional Ingress resources using `additionalIngresses`. This is useful for:

- IoT devices that don't support TLS (e.g., DLNA, Ecowitt weather stations)
- Exposing specific paths without a hostname requirement
- Routing to different services/ports

Example configuration:

```yaml
# First, expose an additional port and service (if needed)
additionalPorts:
  - name: dlna
    containerPort: 5555
    protocol: TCP

additionalServices:
  - name: dlna
    port: 5555
    targetPort: dlna
    type: ClusterIP
    protocol: TCP

# Then create additional ingresses
additionalIngresses:
  # Path-only routing (no host) for DLNA devices
  - name: dlna
    annotations:
      nginx.ingress.kubernetes.io/ssl-redirect: "false"
    rules:
      - paths:
          - path: /notify
            pathType: Prefix
            serviceName: home-assistant-dlna
            servicePort: 5555

  # IoT device webhook endpoint
  - name: iot-webhook
    className: nginx
    rules:
      - host: iot.example.local
        paths:
          - path: /api/webhook
            pathType: Prefix
            # Uses main HA service by default
```

Each additional ingress supports:
- `name`: Unique identifier (used in ingress name as `<release>-home-assistant-<name>`)
- `className`: Ingress class name (optional)
- `labels`: Additional labels (optional)
- `annotations`: Ingress annotations (optional)
- `rules`: List of ingress rules
  - `host`: Hostname (optional - omit for path-only routing)
  - `paths`: List of paths
    - `path`: URL path
    - `pathType`: `Exact`, `Prefix`, or `ImplementationSpecific`
    - `serviceName`: Target service (defaults to main Home Assistant service)
    - `servicePort`: Target port (defaults to `service.port`)
- `tls`: TLS configuration (optional)

## HTTPRoute (Gateway API)

As an alternative to a traditional Ingress, the chart can expose Home Assistant
through a [Gateway API](https://gateway-api.sigs.k8s.io/) `HTTPRoute`.

`httpRoute.enabled` is an independent toggle (disabled by default), so it can be
used on its own or alongside `ingress.enabled` during a migration.

### Prerequisites

This chart only renders an `HTTPRoute`; it does **not** bundle the Gateway API
CRDs or a Gateway controller. Those are cluster infrastructure that must be
installed separately before enabling `httpRoute`:

1. Install the Gateway API CRDs, for example:

   ```bash
   kubectl apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.5.1/standard-install.yaml
   ```

2. Install a Gateway controller (for example [Envoy Gateway](https://gateway.envoyproxy.io/),
   NGINX Gateway Fabric, or Istio) and create a `Gateway` for the `HTTPRoute` to
   attach to via `httpRoute.parentRefs`.

Example configuration:

```yaml
httpRoute:
  enabled: true
  parentRefs:
    - name: example-gateway
      namespace: gateway-system
      sectionName: https
  hostnames:
    - home-assistant.example.com
```

`httpRoute.parentRefs` is required when `httpRoute.enabled` is `true`: the chart
fails the render with a clear message if it is left empty, since a route with no
`parentRefs` would not attach to any Gateway. Enabling `httpRoute` also applies the
reverse-proxy settings (`use_x_forwarded_for` / `trusted_proxies`), the same as
`ingress`, so client IPs are handled correctly behind the Gateway. See
[HTTP settings and reverse proxies](#http-settings-and-reverse-proxies-home-assistant-20268)
for how these are applied per Home Assistant version.

The route forwards traffic to the main Home Assistant service on
`service.port`. When `httpRoute.matches` is empty a single `PathPrefix: /`
match is generated; set it to define custom path matching, for example:

```yaml
httpRoute:
  enabled: true
  parentRefs:
    - name: example-gateway
  matches:
    - path:
        type: PathPrefix
        value: /
```

## HostPort and HostNetwork

To enable hostPort, set `hostPort.enabled` to `true`. In addition, you can specify the `hostPort.port` value. The default value is `8123`.
To enable hostNetwork, set `hostNetwork` to `true`.
HostNetwork is required for auto-discovery of Home Assistant, when not using auto-discovery, hostNetwork is not required and not recommended.

## Network Policies

You can define a network policy attached to the pod generated by this chart.
Two flavors are available, Kubernetes native policy or Cilium CNI policy; you can use one or the other depending on your setup and the level of control you want, since Cilium allows more control (over DNS queries, for example).

Default values for network policy consist only in ingress flow allowed for http port.

Example of fully enforced Cilium with DNS filtering, allowing NodeRED ingress and MQTT egress

```yaml
networkPolicy:
  enabled: true
  flavor: cilium
  cilium:
    egress:
    # HTTPS
    - toFQDNs: &dns_names
      - matchName: aa015h6buqvih86i1.api.met.no
      - matchName: account-link.nabucasa.com
      - matchName: alerts.home-assistant.io
      - matchName: brands.home-assistant.io
      - matchName: data-v2.hacs.xyz
      - matchName: de1.api.radio-browser.info
      - matchName: files.pythonhosted.org
      - matchName: _api._tcp.radio-browser.info
      - matchName: mobile-apps.home-assistant.io
      - matchName: wheels.home-assistant.io
      toPorts:
      - ports:
        - port: "443"
          protocol: TCP
    # DNS
    - toEndpoints:
      - matchLabels:
          k8s:io.kubernetes.pod.namespace: kube-system
          k8s:k8s-app: kube-dns
      toPorts:
      - ports:
        - port: "53"
          protocol: UDP
        - port: "53"
          protocol: TCP
        rules:
          dns: *dns_names
    # internal devices
    - toCIDR:
      # private home components
      - 10.1.20.128/28
    # multicast
    # SSDP / UPnP
    - toCIDR:
      - 239.255.255.250/32
      toPorts:
      - ports:
        - port: "1900"
          protocol: UDP
    # mDNS / Bonjour / Avahi
    - toCIDR:
      - 224.0.0.251/32
      toPorts:
      - ports:
        - port: "5353"
          protocol: UDP
    - toCIDR:
      - 255.255.255.255/32
      toPorts:
      - ports:
        - port: "1982"
          protocol: UDP
    # to mqtt
    - toEndpoints:
      - matchLabels:
          k8s:io.kubernetes.pod.namespace: mosquitto
          k8s:app.kubernetes.io/instance: mosquitto
          k8s:app.kubernetes.io/name: mosquitto
      toPorts:
      - ports:
        - port: '1883'
          protocol: TCP
        - port: '8883'
          protocol: TCP
    ingress:
    # from nodered
    - fromEndpoints:
      - matchLabels:
          k8s:app.kubernetes.io/instance: nodered
          k8s:app.kubernetes.io/name: node-red
          k8s:io.kubernetes.pod.namespace: nodered
```

Example of a simple Kubernetes policy with minimal filtering

```yaml
networkPolicy:
  enabled: true
  ingress:
  - ports:
    - protocol: TCP
      port: http
  - from:
    - namespaceSelector:
        matchLabels:
          kubernetes.io/metadata.name: nodered
      podSelector:
        matchLabels:
          app.kubernetes.io/instance: nodered
          app.kubernetes.io/name: node-red
  egress:
  - to:
    - namespaceSelector:
        matchLabels:
          kubernetes.io/metadata.name: mosquitto
      podSelector:
        matchLabels:
          app.kubernetes.io/instance: mosquitto
          app.kubernetes.io/name: mosquitto
    ports:
    - port: 1883
      protocol: TCP
    - port: 8883
      protocol: TCP
```

## ServiceMonitor

If you have the Prometheus Operator installed, you can enable a ServiceMonitor to scrape Home Assistant metrics by setting `serviceMonitor.enabled` to `true`. This requires the [Prometheus integration](https://www.home-assistant.io/integrations/prometheus/) to be configured in Home Assistant.

```yaml
serviceMonitor:
  enabled: true
  # Set a custom namespace for the ServiceMonitor (optional)
  namespace: "monitoring"
  # Authentication is required by default; set to false to disable it
  requiresAuth: true
  scrapeInterval: 30s
  labels:
    release: prometheus
  # Bearer token authentication configuration (optional)
  bearerToken:
    secretName: "prometheus-token"
    secretKey: "token"
```

Authentication is required by default. To expose the Prometheus endpoint without authentication, explicitly set `requiresAuth` to `false`:

```yaml
serviceMonitor:
  requiresAuth: false
```

This allows scraping without a bearer token. Keep `requiresAuth` enabled when the endpoint should remain protected.

### Bearer Token Authentication

To use bearer token authentication for the ServiceMonitor, simply provide both:
- `secretName`: The name of the Kubernetes secret containing the token
- `secretKey`: The key within that secret containing the actual token

This lets you secure the metrics endpoint with a bearer token that Prometheus will use for authentication.


## Addons

The Home Assistant chart supports the following addons:

* [code-server](https://github.com/coder/code-server)

## Additional volumes and volume mounts

To add additional volumes and volume mounts, you can use the `additionalVolumes` and `additionalMounts` values. The default values are `[]`.
Example mounting usb devices:

```yaml

additionalVolumes:
  - hostPath:
      path: >-
        /dev/serial/by-id/usb-ITEAD_SONOFF_Zigbee_3.0_USB_Dongle_Plus_V2_20230509111242-if00
      type: CharDevice
    name: usb

additionalMounts:
  - mountPath: /dev/ttyACM0
    name: usb

```

Note: When mounting usb devices, you need to set the `securityContext.privileged` value to `true`.

## Advanced Configuration

### Init Containers

Use init containers to perform tasks before starting Home Assistant, such as waiting for a dependency:

```yaml
initContainers:
  - name: init-myservice
    image: busybox
    command: ['sh', '-c', 'until nslookup myservice; do echo waiting for myservice; sleep 2; done;']
```

### Home Assistant Configuration

Customize Home Assistant's configuration directly through the Helm chart:

```yaml
# Configuration for Home Assistant
configuration:
  # Enable or disable the configuration setup for Home Assistant
  enabled: true
  # Force init will merge the current configuration file with the default configuration on every start
  # This is useful when you want to ensure that the configuration file is always up to date
  forceInit: true
  # List of trusted proxies in the format of CIDR notation in a case of using a reverse proxy
  # Here is the list of the most common private IP ranges, use your list of possible trusted proxies, usually, it's the IP of the reverse proxy
  trusted_proxies:
    - 10.42.0.0/16      # Add the IP address of your cluster CIDR
  # Editing templateConfig allows you to customize the configuration.yaml file
  # You can use Go template functions to customize the configuration
  templateConfig: |-
    # Loads default set of integrations. Do not remove.
    default_config:

    {{- if and (include "home-assistant.httpYamlSupported" .) (or .Values.ingress.enabled .Values.ingress.external .Values.httpRoute.enabled) }}
    http:
      use_x_forwarded_for: true
      trusted_proxies:
        {{- range .Values.configuration.trusted_proxies }}
        - {{ . }}
        {{- end }}
    {{- end}}
    # Load frontend themes from the themes folder
    frontend:
      themes: !include_dir_merge_named themes

    automation: !include automations.yaml
    script: !include scripts.yaml
    scene: !include scenes.yaml
```

This allows for dynamic configuration based on your Helm values.

### HTTP settings and reverse proxies (Home Assistant 2026.8+)

Home Assistant 2026.8 deprecated the `http:` block in `configuration.yaml` (it stops
working in 2027.2). The settings now live in `/config/.storage/http` and are managed
from the UI under Settings > System > Network. The chart handles this by Home Assistant
version (taken from `image.tag`, or the chart `appVersion` when the tag is unset):

- **2026.8 and newer** (including non-semver tags such as `stable`): when `ingress` or
  `httpRoute` is enabled, the init script seeds `/config/.storage/http` with
  `use_x_forwarded_for` and `configuration.trusted_proxies`, but only on a genuinely
  fresh install: the script just created `configuration.yaml` and the created file has
  no `http:` block. Any pre-existing configuration (including `http` settings loaded
  via packages or includes) and any existing `/config/.storage/http` are left alone,
  so settings changed from the UI are preserved and upgraded installations are left
  to Home Assistant's own one-time import.
- **Older than 2026.8**: the `http:` block is rendered into `configuration.yaml`
  as before.

Notes for existing installations:

- After upgrading to 2026.8, Home Assistant imports your `http:` block into the UI once
  and raises a repair issue. Verify the imported values under Settings > System >
  Network, then delete the `http:` block from your `/config/configuration.yaml`; the
  chart does not edit that file.
- On 2026.8+, changing `configuration.trusted_proxies` in values affects only fresh
  installations. On a running instance, update the proxies from the UI.
- If you override `configuration.initScript` with a copy predating the seeding logic,
  fresh installs on 2026.8+ get no trusted proxies at all (the `http:` block is no
  longer rendered): port the "Seed the http settings storage" section from the default
  script into your override.


## code-server

To enable the code-server addon, set `addons.codeserver.enabled` to `true`. In addition, you can specify the `addons.codeserver.resources` values. The default value is `{}`.
To be able to access the code-server addon, you need to enable the ingress for the code-server addon by setting `addons.codeserver.ingress.enabled` to `true` or setting `service.type` to `NodePort` or `LoadBalancer`.

### Authentication

By default, authentication is disabled for code-server for backward compatibility (`addons.codeserver.auth.enabled: false`). However, it is **strongly recommended** to enable authentication, especially when exposing code-server via ingress or external access. You have three options for configuring authentication:

1. **Use an existing Kubernetes secret** (recommended for production):
   ```yaml
   addons:
     codeserver:
       enabled: true
       auth:
         enabled: true
         existingSecret: "my-codeserver-secret"
   ```
   The secret should contain a key named `password` with your desired password.

2. **Set a password directly in values**:
   ```yaml
   addons:
     codeserver:
       enabled: true
       auth:
         enabled: true
         password: "my-secure-password"
   ```

3. **Let code-server generate a random password**:
   ```yaml
   addons:
     codeserver:
       enabled: true
       auth:
         enabled: true
   ```
   The randomly generated password will be printed in the code-server container logs. You can retrieve it with:
   ```bash
   kubectl logs <pod-name> -c codeserver
   ```

4. **Disable authentication** (not recommended for production):
   ```yaml
   addons:
     codeserver:
       enabled: true
       auth:
         enabled: false
   ```

### File permissions on `/config`

The Home Assistant container runs as root, while the code-server image runs as user `1000` (`coder`). Both mount the same `/config` volume, so on storage that enforces ownership (NFS, Ceph RBD, hostPath and most other backends) files created by Home Assistant are owned by root and code-server cannot write to them. The symptom is a read-only editor or "permission denied" when saving, typically on volumes migrated from an existing installation. See [#130](https://github.com/pajikos/home-assistant-helm-chart/issues/130).

The chart applies `securityContext` to both containers, so there are two ways to line the users up:

1. **Run code-server as root as well** (simplest). Home Assistant keeps working, and code-server gets full access to `/config`. Only do this with authentication enabled and the addon not exposed publicly:
   ```yaml
   securityContext:
     runAsUser: 0
     runAsGroup: 0
   addons:
     codeserver:
       enabled: true
       auth:
         enabled: true
         existingSecret: "my-codeserver-secret"
   ```

2. **Run both containers as `1000` and fix ownership once with an init container**. Home Assistant can run as a non-root user, but note that some integrations that need raw device or network access may stop working:
   ```yaml
   securityContext:
     runAsUser: 1000
     runAsGroup: 1000
   podSecurityContext:
     fsGroup: 1000
   initContainers:
     - name: fix-permissions
       image: busybox
       command: ['sh', '-c', 'chown -R 1000:1000 /config']
       securityContext:
         runAsUser: 0
       volumeMounts:
         - name: home-assistant   # the volume is named after the release fullname
           mountPath: /config
   ```
   Replace `home-assistant` with the release fullname if you install the chart under a different release name.

## Upgrade Notes (v0.3)

This release adds support for both `StatefulSet` (default/legacy) and `Deployment` controllers, and clarifies persistence usage.

### Key Changes
- New value: `controller.type`—default remains `StatefulSet` for backward compatibility; use `Deployment` by setting `controller.type: Deployment`.
- The auto-generated PVC for `controller.type: Deployment` is now named `<fullname>-pvc` (vs. prior defaults for StatefulSet). Update all references if switching controller type!
- `persistence.existingClaim` is only supported with Deployment; `persistence.existingVolume` with StatefulSet.
- Manual cleanup may be needed if switching controller kind (e.g. legacy StatefulSet/PVC may remain until manually deleted).

### Migration Guidance
- If you keep using StatefulSet, no changes required.
- If switching to Deployment:
  - Update any automation or manifests to refer to the new PVC name (`-pvc` suffix).
  - Review and clean up old StatefulSet/volume resources as needed after migration.

See "Controller Type" and "Persistence" sections above for full explanation.
