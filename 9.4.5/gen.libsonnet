{
  collabora: {
    autoscaling: {
      // Default: `false`
      withEnabled(enabled): { collabora+: { autoscaling+: { enabled: enabled } } },
    },
    collabora: {
      existingSecret: {
        // Default: `false`
        withEnabled(enabled): { collabora+: { collabora+: { existingSecret+: { enabled: enabled } } } },
        // Default: `"password"`
        withPasswordKey(passwordKey): { collabora+: { collabora+: { existingSecret+: { passwordKey: passwordKey } } } },
        // Default: `""`
        withSecretName(secretName): { collabora+: { collabora+: { existingSecret+: { secretName: secretName } } } },
        // Default: `"username"`
        withUsernameKey(usernameKey): { collabora+: { collabora+: { existingSecret+: { usernameKey: usernameKey } } } },
      },
      // Transforms each element using the function f.
      mapAliasgroups(f): { collabora+: { collabora+: { aliasgroups: std.map(f, super.aliasgroups) } } },
      withAliasgroups(aliasgroups): { collabora+: { collabora+: { aliasgroups: if std.isArray(v=aliasgroups) then aliasgroups else [aliasgroups] } } },
      // **Note:** This function appends passed data to existing values
      withAliasgroupsMixin(aliasgroups): { collabora+: { collabora+: { aliasgroups+: if std.isArray(v=aliasgroups) then aliasgroups else [aliasgroups] } } },
      withExistingSecret(existingSecret): { collabora+: { collabora+: { existingSecret: existingSecret } } },
      // **Note:** This function merges passed data with existing values
      withExistingSecretMixin(existingSecret): { collabora+: { collabora+: { existingSecret+: existingSecret } } },
      // Default: `"--o:ssl.enable=false"`
      withExtraParams(extraParams): { collabora+: { collabora+: { extra_params: extraParams } } },
      // Default: `"examplepass"`
      withPassword(password): { collabora+: { collabora+: { password: password } } },
      withServerName(serverName): { collabora+: { collabora+: { server_name: serverName } } },
      // Default: `"admin"`
      withUsername(username): { collabora+: { collabora+: { username: username } } },
    },
    ingress: {
      // Helpers to construct a single item of `hosts`.
      hosts: {
        // Transforms each element using the function f.
        mapPaths(f): { paths: std.map(f, super.paths) },
        // Helpers to construct a single item of `paths`.
        paths: {
          // Default: `"/"`
          withPath(path): { path: path },
          // Default: `"ImplementationSpecific"`
          withPathType(pathType): { pathType: pathType },
        },
        // Default: `"chart-example.local"`
        withHost(host): { host: host },
        withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
        // **Note:** This function appends passed data to existing values
        withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
      },
      // Transforms each element using the function f.
      mapHosts(f): { collabora+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { collabora+: { ingress+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { collabora+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { collabora+: { ingress+: { annotations+: annotations } } },
      // Default: `""`
      withClassName(className): { collabora+: { ingress+: { className: className } } },
      // Default: `false`
      withEnabled(enabled): { collabora+: { ingress+: { enabled: enabled } } },
      withHosts(hosts): { collabora+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { collabora+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withTls(tls): { collabora+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { collabora+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    withAutoscaling(autoscaling): { collabora+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { collabora+: { autoscaling+: autoscaling } },
    withCollabora(collabora): { collabora+: { collabora: collabora } },
    // **Note:** This function merges passed data with existing values
    withCollaboraMixin(collabora): { collabora+: { collabora+: collabora } },
    // Default: `false`
    withEnabled(enabled): { collabora+: { enabled: enabled } },
    withIngress(ingress): { collabora+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { collabora+: { ingress+: ingress } },
    withResources(resources): { collabora+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { collabora+: { resources+: resources } },
  },
  cronjob: {
    cronjob: {
      // Transforms each element using the function f.
      mapCommand(f): { cronjob+: { cronjob+: { command: std.map(f, super.command) } } },
      withActiveDeadlineSeconds(activeDeadlineSeconds): { cronjob+: { cronjob+: { activeDeadlineSeconds: activeDeadlineSeconds } } },
      withAffinity(affinity): { cronjob+: { cronjob+: { affinity: affinity } } },
      // **Note:** This function merges passed data with existing values
      withAffinityMixin(affinity): { cronjob+: { cronjob+: { affinity+: affinity } } },
      withAnnotations(annotations): { cronjob+: { cronjob+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { cronjob+: { cronjob+: { annotations+: annotations } } },
      // Default: `1`
      withBackoffLimit(backoffLimit): { cronjob+: { cronjob+: { backoffLimit: backoffLimit } } },
      withCommand(command): { cronjob+: { cronjob+: { command: if std.isArray(v=command) then command else [command] } } },
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { cronjob+: { cronjob+: { command+: if std.isArray(v=command) then command else [command] } } },
      // Default: `5`
      withFailedJobsHistoryLimit(failedJobsHistoryLimit): { cronjob+: { cronjob+: { failedJobsHistoryLimit: failedJobsHistoryLimit } } },
      // Additional labels for cronjob
      withLabels(labels): { cronjob+: { cronjob+: { labels: labels } } },
      // Additional labels for cronjob
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { cronjob+: { cronjob+: { labels+: labels } } },
      // Additional labels for cronjob pod
      withPodLabels(podLabels): { cronjob+: { cronjob+: { podLabels: podLabels } } },
      // Additional labels for cronjob pod
      //
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { cronjob+: { cronjob+: { podLabels+: podLabels } } },
      // priority class for the cron job. Overrides .Values.priorityClassName
      //
      // Default: `""`
      withPriorityClassName(priorityClassName): { cronjob+: { cronjob+: { priorityClassName: priorityClassName } } },
      withResources(resources): { cronjob+: { cronjob+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { cronjob+: { cronjob+: { resources+: resources } } },
      // Default: `"*/5 * * * *"`
      withSchedule(schedule): { cronjob+: { cronjob+: { schedule: schedule } } },
      withSecurityContext(securityContext): { cronjob+: { cronjob+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { cronjob+: { cronjob+: { securityContext+: securityContext } } },
      // Default: `3`
      withSuccessfulJobsHistoryLimit(successfulJobsHistoryLimit): { cronjob+: { cronjob+: { successfulJobsHistoryLimit: successfulJobsHistoryLimit } } },
      // Default: `false`
      withSuspend(suspend): { cronjob+: { cronjob+: { suspend: suspend } } },
    },
    sidecar: {
      // Transforms each element using the function f.
      mapCommand(f): { cronjob+: { sidecar+: { command: std.map(f, super.command) } } },
      withCommand(command): { cronjob+: { sidecar+: { command: if std.isArray(v=command) then command else [command] } } },
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { cronjob+: { sidecar+: { command+: if std.isArray(v=command) then command else [command] } } },
      withLifecycle(lifecycle): { cronjob+: { sidecar+: { lifecycle: lifecycle } } },
      // **Note:** This function merges passed data with existing values
      withLifecycleMixin(lifecycle): { cronjob+: { sidecar+: { lifecycle+: lifecycle } } },
      withResources(resources): { cronjob+: { sidecar+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { cronjob+: { sidecar+: { resources+: resources } } },
      withSecurityContext(securityContext): { cronjob+: { sidecar+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { cronjob+: { sidecar+: { securityContext+: securityContext } } },
    },
    withCronjob(cronjob): { cronjob+: { cronjob: cronjob } },
    // **Note:** This function merges passed data with existing values
    withCronjobMixin(cronjob): { cronjob+: { cronjob+: cronjob } },
    // Default: `false`
    withEnabled(enabled): { cronjob+: { enabled: enabled } },
    withSidecar(sidecar): { cronjob+: { sidecar: sidecar } },
    // **Note:** This function merges passed data with existing values
    withSidecarMixin(sidecar): { cronjob+: { sidecar+: sidecar } },
    // Default: `"sidecar"`
    withType(type): { cronjob+: { type: type } },
  },
  dnsConfig: {
    // Transforms each element using the function f.
    mapOptions(f): { dnsConfig+: { options: std.map(f, super.options) } },
    // Custom dns config for Nextcloud containers. You can for example configure ndots. This may be needed in some clusters with alpine images. options: - name: ndots value: "1"
    withOptions(options): { dnsConfig+: { options: if std.isArray(v=options) then options else [options] } },
    // Custom dns config for Nextcloud containers. You can for example configure ndots. This may be needed in some clusters with alpine images. options: - name: ndots value: "1"
    //
    // **Note:** This function appends passed data to existing values
    withOptionsMixin(options): { dnsConfig+: { options+: if std.isArray(v=options) then options else [options] } },
  },
  externalDatabase: {
    existingSecret: {
      // e.g. db-name
      withDatabaseKey(databaseKey): { externalDatabase+: { existingSecret+: { databaseKey: databaseKey } } },
      // Default: `false`
      withEnabled(enabled): { externalDatabase+: { existingSecret+: { enabled: enabled } } },
      // e.g. db-hostname-or-ip
      withHostKey(hostKey): { externalDatabase+: { existingSecret+: { hostKey: hostKey } } },
      // Default: `"db-password"`
      withPasswordKey(passwordKey): { externalDatabase+: { existingSecret+: { passwordKey: passwordKey } } },
      // e.g. nameofsecret
      withSecretName(secretName): { externalDatabase+: { existingSecret+: { secretName: secretName } } },
      // Default: `"db-username"`
      withUsernameKey(usernameKey): { externalDatabase+: { existingSecret+: { usernameKey: usernameKey } } },
    },
    // Default: `"nextcloud"`
    withDatabase(database): { externalDatabase+: { database: database } },
    // Default: `false`
    withEnabled(enabled): { externalDatabase+: { enabled: enabled } },
    withExistingSecret(existingSecret): { externalDatabase+: { existingSecret: existingSecret } },
    // **Note:** This function merges passed data with existing values
    withExistingSecretMixin(existingSecret): { externalDatabase+: { existingSecret+: existingSecret } },
    // Default: `""`
    withHost(host): { externalDatabase+: { host: host } },
    // Default: `""`
    withPassword(password): { externalDatabase+: { password: password } },
    // Default: `"mysql"`
    withType(type): { externalDatabase+: { type: type } },
    // Default: `"nextcloud"`
    withUser(user): { externalDatabase+: { user: user } },
  },
  externalRedis: {
    existingSecret: {
      // Default: `false`
      withEnabled(enabled): { externalRedis+: { existingSecret+: { enabled: enabled } } },
      // Default: `"redis-password"`
      withPasswordKey(passwordKey): { externalRedis+: { existingSecret+: { passwordKey: passwordKey } } },
    },
    // Default: `false`
    withEnabled(enabled): { externalRedis+: { enabled: enabled } },
    withExistingSecret(existingSecret): { externalRedis+: { existingSecret: existingSecret } },
    // **Note:** This function merges passed data with existing values
    withExistingSecretMixin(existingSecret): { externalRedis+: { existingSecret+: existingSecret } },
    // Default: `""`
    withHost(host): { externalRedis+: { host: host } },
    // Default: `""`
    withPassword(password): { externalRedis+: { password: password } },
    // Default: `"6379"`
    withPort(port): { externalRedis+: { port: port } },
  },
  global: {
    image: {
      // if set it will overwrite all registry entries
      withRegistry(registry): { global+: { image+: { registry: registry } } },
    },
    security: {
      // Default: `true`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withImage(image): { global+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { global+: { image+: image } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
  },
  hpa: {
    // Default: `60`
    withCputhreshold(cputhreshold): { hpa+: { cputhreshold: cputhreshold } },
    // Default: `false`
    withEnabled(enabled): { hpa+: { enabled: enabled } },
    // Default: `10`
    withMaxPods(maxPods): { hpa+: { maxPods: maxPods } },
    // Default: `1`
    withMinPods(minPods): { hpa+: { minPods: minPods } },
  },
  httpRoute: {
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Transforms each element using the function f.
    mapRules(f): { httpRoute+: { rules: std.map(f, super.rules) } },
    // Helpers to construct a single item of `rules`.
    //
    // List of rules and filters applied.
    rules: {
      // Transforms each element using the function f.
      mapMatches(f): { matches: std.map(f, super.matches) },
      // Helpers to construct a single item of `matches`.
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"/"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
    },
    // Add the standard Nextcloud service discovery redirects (`/.well-known/carddav` and `/.well-known/caldav` -> `/remote.php/dav`) as Gateway API `RequestRedirect` rules. Unlike the ingress-nginx server snippet this needs no implementation-specific config. Set to false to opt out.
    wellKnown: {
      // Default: `true`
      withEnabled(enabled): { httpRoute+: { wellKnown+: { enabled: enabled } } },
    },
    // Route annotations
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // Route annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    // Set the route apiVersion
    //
    // Default: `"gateway.networking.k8s.io/v1"`
    withApiVersion(apiVersion): { httpRoute+: { apiVersion: apiVersion } },
    // Enable an HTTPRoute resource for nextcloud .
    //
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    // Route hostnames
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Route hostnames
    //
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Set the route kind
    //
    // Default: `"HTTPRoute"`
    withKind(kind): { httpRoute+: { kind: kind } },
    // Route labels
    withLabels(labels): { httpRoute+: { labels: labels } },
    // Route labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    // Reference to parent gateways
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // Reference to parent gateways
    //
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // List of rules and filters applied.
    withRules(rules): { httpRoute+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // List of rules and filters applied.
    //
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { httpRoute+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
    // Add the standard Nextcloud service discovery redirects (`/.well-known/carddav` and `/.well-known/caldav` -> `/remote.php/dav`) as Gateway API `RequestRedirect` rules. Unlike the ingress-nginx server snippet this needs no implementation-specific config. Set to false to opt out.
    withWellKnown(wellKnown): { httpRoute+: { wellKnown: wellKnown } },
    // Add the standard Nextcloud service discovery redirects (`/.well-known/carddav` and `/.well-known/caldav` -> `/remote.php/dav`) as Gateway API `RequestRedirect` rules. Unlike the ingress-nginx server snippet this needs no implementation-specific config. Set to false to opt out.
    //
    // **Note:** This function merges passed data with existing values
    withWellKnownMixin(wellKnown): { httpRoute+: { wellKnown+: wellKnown } },
  },
  image: {
    // Default: `"apache"`
    withFlavor(flavor): { image+: { flavor: flavor } },
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // Default: `"library/nextcloud"`
    withRepository(repository): { image+: { repository: repository } },
    withTag(tag): { image+: { tag: tag } },
  },
  imaginary: {
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { imaginary+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Imaginary image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { imaginary+: { image+: { pullPolicy: pullPolicy } } },
      // Imaginary image pull secrets
      withPullSecrets(pullSecrets): { imaginary+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Imaginary image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { imaginary+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Imaginary image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { imaginary+: { image+: { registry: registry } } },
      // Imaginary image name
      //
      // Default: `"h2non/imaginary"`
      withRepository(repository): { imaginary+: { image+: { repository: repository } } },
      // Imaginary image tag
      //
      // Default: `"1.2.4"`
      withTag(tag): { imaginary+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Default: `true`
      withEnabled(enabled): { imaginary+: { livenessProbe+: { enabled: enabled } } },
      // Default: `3`
      withFailureThreshold(failureThreshold): { imaginary+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { imaginary+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { imaginary+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { imaginary+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { imaginary+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { imaginary+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    readinessProbe: {
      // Default: `true`
      withEnabled(enabled): { imaginary+: { readinessProbe+: { enabled: enabled } } },
      // Default: `3`
      withFailureThreshold(failureThreshold): { imaginary+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { imaginary+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { imaginary+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { imaginary+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Optional security context for the Imaginary container
    securityContext: {
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { imaginary+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `1000`
      withRunAsUser(runAsUser): { imaginary+: { securityContext+: { runAsUser: runAsUser } } },
    },
    service: {
      // Additional annotations for service imaginary
      withAnnotations(annotations): { imaginary+: { service+: { annotations: annotations } } },
      // Additional annotations for service imaginary
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { imaginary+: { service+: { annotations+: annotations } } },
      // Additional labels for service imaginary
      withLabels(labels): { imaginary+: { service+: { labels: labels } } },
      // Additional labels for service imaginary
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { imaginary+: { service+: { labels+: labels } } },
      // Imaginary: LoadBalancerIp for service type LoadBalancer
      withLoadBalancerIP(loadBalancerIP): { imaginary+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Imaginary: NodePort for service type NodePort
      withNodePort(nodePort): { imaginary+: { service+: { nodePort: nodePort } } },
      // Imaginary: Kubernetes Service type
      //
      // Default: `"ClusterIP"`
      withType(type): { imaginary+: { service+: { type: type } } },
    },
    // Start Imgaginary
    //
    // Default: `false`
    withEnabled(enabled): { imaginary+: { enabled: enabled } },
    withImage(image): { imaginary+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { imaginary+: { image+: image } },
    withLivenessProbe(livenessProbe): { imaginary+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { imaginary+: { livenessProbe+: livenessProbe } },
    // Imaginary pod nodeSelector
    withNodeSelector(nodeSelector): { imaginary+: { nodeSelector: nodeSelector } },
    // Imaginary pod nodeSelector
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { imaginary+: { nodeSelector+: nodeSelector } },
    // Additional annotations for imaginary
    withPodAnnotations(podAnnotations): { imaginary+: { podAnnotations: podAnnotations } },
    // Additional annotations for imaginary
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { imaginary+: { podAnnotations+: podAnnotations } },
    // Additional labels for imaginary
    withPodLabels(podLabels): { imaginary+: { podLabels: podLabels } },
    // Additional labels for imaginary
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { imaginary+: { podLabels+: podLabels } },
    // Optional security context for the Imaginary pod (applies to all containers in the pod)
    withPodSecurityContext(podSecurityContext): { imaginary+: { podSecurityContext: podSecurityContext } },
    // Optional security context for the Imaginary pod (applies to all containers in the pod)
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { imaginary+: { podSecurityContext+: podSecurityContext } },
    // priority class for imaginary. Overrides .Values.priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { imaginary+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { imaginary+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { imaginary+: { readinessProbe+: readinessProbe } },
    // Number of imaginary pod replicas to deploy
    //
    // Default: `1`
    withReplicaCount(replicaCount): { imaginary+: { replicaCount: replicaCount } },
    // imaginary resources
    withResources(resources): { imaginary+: { resources: resources } },
    // imaginary resources
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { imaginary+: { resources+: resources } },
    // Optional security context for the Imaginary container
    withSecurityContext(securityContext): { imaginary+: { securityContext: securityContext } },
    // Optional security context for the Imaginary container
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { imaginary+: { securityContext+: securityContext } },
    withService(service): { imaginary+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { imaginary+: { service+: service } },
    // Imaginary pod tolerations
    withTolerations(tolerations): { imaginary+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Imaginary pod tolerations
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { imaginary+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Imaginary pod topologySpreadConstraints
    withTopologySpreadConstraints(topologySpreadConstraints): { imaginary+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Imaginary pod topologySpreadConstraints
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { imaginary+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
  },
  ingress: {
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withLabels(labels): { ingress+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { ingress+: { labels+: labels } },
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Default: `"Prefix"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
  },
  internalDatabase: {
    // Default: `true`
    withEnabled(enabled): { internalDatabase+: { enabled: enabled } },
    // Default: `"nextcloud"`
    withName(name): { internalDatabase+: { name: name } },
  },
  livenessProbe: {
    // Default: `true`
    withEnabled(enabled): { livenessProbe+: { enabled: enabled } },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Default: `10`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapExtraManifests(f): { extraManifests: std.map(f, super.extraManifests) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  mariadb: {
    auth: {
      // Default: `"nextcloud"`
      withDatabase(database): { mariadb+: { auth+: { database: database } } },
      // Default: `""`
      withExistingSecret(existingSecret): { mariadb+: { auth+: { existingSecret: existingSecret } } },
      // Default: `"changeme"`
      withPassword(password): { mariadb+: { auth+: { password: password } } },
      // Default: `"nextcloud"`
      withUsername(username): { mariadb+: { auth+: { username: username } } },
    },
    global: {
      // Default: `""`
      withDefaultStorageClass(defaultStorageClass): { mariadb+: { global+: { defaultStorageClass: defaultStorageClass } } },
    },
    image: {
      // Default: `"docker.io"`
      withRegistry(registry): { mariadb+: { image+: { registry: registry } } },
      // Default: `"bitnamilegacy/mariadb"`
      withRepository(repository): { mariadb+: { image+: { repository: repository } } },
    },
    primary: {
      persistence: {
        // Default: `"ReadWriteOnce"`
        withAccessMode(accessMode): { mariadb+: { primary+: { persistence+: { accessMode: accessMode } } } },
        // Default: `false`
        withEnabled(enabled): { mariadb+: { primary+: { persistence+: { enabled: enabled } } } },
        // Default: `""`
        withExistingClaim(existingClaim): { mariadb+: { primary+: { persistence+: { existingClaim: existingClaim } } } },
        // Default: `"8Gi"`
        withSize(size): { mariadb+: { primary+: { persistence+: { size: size } } } },
        // Default: `""`
        withStorageClass(storageClass): { mariadb+: { primary+: { persistence+: { storageClass: storageClass } } } },
      },
      withPersistence(persistence): { mariadb+: { primary+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { mariadb+: { primary+: { persistence+: persistence } } },
    },
    // Default: `"standalone"`
    withArchitecture(architecture): { mariadb+: { architecture: architecture } },
    withAuth(auth): { mariadb+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { mariadb+: { auth+: auth } },
    // Default: `false`
    withEnabled(enabled): { mariadb+: { enabled: enabled } },
    withGlobal(global): { mariadb+: { global: global } },
    // **Note:** This function merges passed data with existing values
    withGlobalMixin(global): { mariadb+: { global+: global } },
    withImage(image): { mariadb+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { mariadb+: { image+: image } },
    withPrimary(primary): { mariadb+: { primary: primary } },
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { mariadb+: { primary+: primary } },
  },
  metrics: {
    image: {
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { metrics+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"docker.io"`
      withRegistry(registry): { metrics+: { image+: { registry: registry } } },
      // Default: `"xperimental/nextcloud-exporter"`
      withRepository(repository): { metrics+: { image+: { repository: repository } } },
      // Default: `"0.9.2"`
      withTag(tag): { metrics+: { image+: { tag: tag } } },
    },
    info: {
      // Default: `false`
      withApps(apps): { metrics+: { info+: { apps: apps } } },
      // Default: `false`
      withUpdate(update): { metrics+: { info+: { update: update } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { metrics+: { tolerations: std.map(f, super.tolerations) } },
    // security context for the metrics CONTAINER in the pod
    securityContext: {
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { metrics+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `1000`
      withRunAsUser(runAsUser): { metrics+: { securityContext+: { runAsUser: runAsUser } } },
    },
    service: {
      annotations: {
        // Default: `"9205"`
        withPrometheusIoPort(prometheusIoPort): { metrics+: { service+: { annotations+: { 'prometheus.io/port': prometheusIoPort } } } },
        // Default: `"true"`
        withPrometheusIoScrape(prometheusIoScrape): { metrics+: { service+: { annotations+: { 'prometheus.io/scrape': prometheusIoScrape } } } },
      },
      withAnnotations(annotations): { metrics+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { service+: { annotations+: annotations } } },
      withLabels(labels): { metrics+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { service+: { labels+: labels } } },
      withLoadBalancerIP(loadBalancerIP): { metrics+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Default: `"ClusterIP"`
      withType(type): { metrics+: { service+: { type: type } } },
    },
    // Metrics exporter pod affinity
    withAffinity(affinity): { metrics+: { affinity: affinity } },
    // Metrics exporter pod affinity
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { metrics+: { affinity+: affinity } },
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // Default: `false`
    withHttps(https): { metrics+: { https: https } },
    withImage(image): { metrics+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { metrics+: { image+: image } },
    withInfo(info): { metrics+: { info: info } },
    // **Note:** This function merges passed data with existing values
    withInfoMixin(info): { metrics+: { info+: info } },
    // Metrics exporter pod nodeSelector
    withNodeSelector(nodeSelector): { metrics+: { nodeSelector: nodeSelector } },
    // Metrics exporter pod nodeSelector
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { metrics+: { nodeSelector+: nodeSelector } },
    // Metrics exporter pod Annotation
    withPodAnnotations(podAnnotations): { metrics+: { podAnnotations: podAnnotations } },
    // Metrics exporter pod Annotation
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { metrics+: { podAnnotations+: podAnnotations } },
    // Metrics exporter pod Labels
    withPodLabels(podLabels): { metrics+: { podLabels: podLabels } },
    // Metrics exporter pod Labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { metrics+: { podLabels+: podLabels } },
    // security context for the metrics POD
    withPodSecurityContext(podSecurityContext): { metrics+: { podSecurityContext: podSecurityContext } },
    // security context for the metrics POD
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { metrics+: { podSecurityContext+: podSecurityContext } },
    // Default: `1`
    withReplicaCount(replicaCount): { metrics+: { replicaCount: replicaCount } },
    withResources(resources): { metrics+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { metrics+: { resources+: resources } },
    // security context for the metrics CONTAINER in the pod
    withSecurityContext(securityContext): { metrics+: { securityContext: securityContext } },
    // security context for the metrics CONTAINER in the pod
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { metrics+: { securityContext+: securityContext } },
    // Default: `""`
    withServer(server): { metrics+: { server: server } },
    withService(service): { metrics+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { metrics+: { service+: service } },
    // Default: `"5s"`
    withTimeout(timeout): { metrics+: { timeout: timeout } },
    // Default: `false`
    withTlsSkipVerify(tlsSkipVerify): { metrics+: { tlsSkipVerify: tlsSkipVerify } },
    // Default: `""`
    withToken(token): { metrics+: { token: token } },
    // Metrics exporter pod tolerations
    withTolerations(tolerations): { metrics+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Metrics exporter pod tolerations
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { metrics+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  nextcloud: {
    defaultConfigs: {
      // Default: `true`
      withApachePrettyUrlsConfigPhp(apachePrettyUrlsConfigPhp): { nextcloud+: { defaultConfigs+: { 'apache-pretty-urls.config.php': apachePrettyUrlsConfigPhp } } },
      // Default: `true`
      withApcuConfigPhp(apcuConfigPhp): { nextcloud+: { defaultConfigs+: { 'apcu.config.php': apcuConfigPhp } } },
      // Default: `true`
      withAppsConfigPhp(appsConfigPhp): { nextcloud+: { defaultConfigs+: { 'apps.config.php': appsConfigPhp } } },
      // Default: `true`
      withAutoconfigPhp(autoconfigPhp): { nextcloud+: { defaultConfigs+: { 'autoconfig.php': autoconfigPhp } } },
      // adjust openmetrics
      //
      // Default: `true`
      withHelmMetricsConfigPhp(helmMetricsConfigPhp): { nextcloud+: { defaultConfigs+: { 'helm-metrics.config.php': helmMetricsConfigPhp } } },
      // Default: `true`
      withHtaccess(htaccess): { nextcloud+: { defaultConfigs+: { '.htaccess': htaccess } } },
      // imaginary support config
      //
      // Default: `false`
      withImaginaryConfigPhp(imaginaryConfigPhp): { nextcloud+: { defaultConfigs+: { 'imaginary.config.php': imaginaryConfigPhp } } },
      // Default: `true`
      withRedisConfigPhp(redisConfigPhp): { nextcloud+: { defaultConfigs+: { 'redis.config.php': redisConfigPhp } } },
      // Default: `true`
      withReverseProxyConfigPhp(reverseProxyConfigPhp): { nextcloud+: { defaultConfigs+: { 'reverse-proxy.config.php': reverseProxyConfigPhp } } },
      // Default: `true`
      withS3ConfigPhp(s3ConfigPhp): { nextcloud+: { defaultConfigs+: { 's3.config.php': s3ConfigPhp } } },
      // Default: `true`
      withSmtpConfigPhp(smtpConfigPhp): { nextcloud+: { defaultConfigs+: { 'smtp.config.php': smtpConfigPhp } } },
      // Default: `true`
      withSwiftConfigPhp(swiftConfigPhp): { nextcloud+: { defaultConfigs+: { 'swift.config.php': swiftConfigPhp } } },
      // Default: `true`
      withUpgradeDisableWebConfigPhp(upgradeDisableWebConfigPhp): { nextcloud+: { defaultConfigs+: { 'upgrade-disable-web.config.php': upgradeDisableWebConfigPhp } } },
    },
    existingSecret: {
      // Default: `false`
      withEnabled(enabled): { nextcloud+: { existingSecret+: { enabled: enabled } } },
      // Default: `"nextcloud-password"`
      withPasswordKey(passwordKey): { nextcloud+: { existingSecret+: { passwordKey: passwordKey } } },
      // Default: `"smtp-host"`
      withSmtpHostKey(smtpHostKey): { nextcloud+: { existingSecret+: { smtpHostKey: smtpHostKey } } },
      // Default: `"smtp-password"`
      withSmtpPasswordKey(smtpPasswordKey): { nextcloud+: { existingSecret+: { smtpPasswordKey: smtpPasswordKey } } },
      // Default: `"smtp-username"`
      withSmtpUsernameKey(smtpUsernameKey): { nextcloud+: { existingSecret+: { smtpUsernameKey: smtpUsernameKey } } },
      // Default: `""`
      withTokenKey(tokenKey): { nextcloud+: { existingSecret+: { tokenKey: tokenKey } } },
      // Default: `"nextcloud-username"`
      withUsernameKey(usernameKey): { nextcloud+: { existingSecret+: { usernameKey: usernameKey } } },
    },
    hooks: {
      withBeforeStarting(beforeStarting): { nextcloud+: { hooks+: { 'before-starting': beforeStarting } } },
      withPostInstallation(postInstallation): { nextcloud+: { hooks+: { 'post-installation': postInstallation } } },
      withPostUpgrade(postUpgrade): { nextcloud+: { hooks+: { 'post-upgrade': postUpgrade } } },
      withPreInstallation(preInstallation): { nextcloud+: { hooks+: { 'pre-installation': preInstallation } } },
      withPreUpgrade(preUpgrade): { nextcloud+: { hooks+: { 'pre-upgrade': preUpgrade } } },
    },
    mail: {
      smtp: {
        // Default: `"LOGIN"`
        withAuthtype(authtype): { nextcloud+: { mail+: { smtp+: { authtype: authtype } } } },
        // Default: `"domain.com"`
        withHost(host): { nextcloud+: { mail+: { smtp+: { host: host } } } },
        // Default: `"user"`
        withName(name): { nextcloud+: { mail+: { smtp+: { name: name } } } },
        // Default: `"pass"`
        withPassword(password): { nextcloud+: { mail+: { smtp+: { password: password } } } },
        // Default: `465`
        withPort(port): { nextcloud+: { mail+: { smtp+: { port: port } } } },
        // Default: `"ssl"`
        withSecure(secure): { nextcloud+: { mail+: { smtp+: { secure: secure } } } },
      },
      // Default: `"domain.com"`
      withDomain(domain): { nextcloud+: { mail+: { domain: domain } } },
      // Default: `false`
      withEnabled(enabled): { nextcloud+: { mail+: { enabled: enabled } } },
      // Default: `"user"`
      withFromAddress(fromAddress): { nextcloud+: { mail+: { fromAddress: fromAddress } } },
      withSmtp(smtp): { nextcloud+: { mail+: { smtp: smtp } } },
      // **Note:** This function merges passed data with existing values
      withSmtpMixin(smtp): { nextcloud+: { mail+: { smtp+: smtp } } },
    },
    // Transforms each element using the function f.
    mapExtraInitContainers(f): { nextcloud+: { extraInitContainers: std.map(f, super.extraInitContainers) } },
    // Transforms each element using the function f.
    mapExtraSidecarContainers(f): { nextcloud+: { extraSidecarContainers: std.map(f, super.extraSidecarContainers) } },
    // Transforms each element using the function f.
    mapTrustedDomains(f): { nextcloud+: { trustedDomains: std.map(f, super.trustedDomains) } },
    mariaDbInitContainer: {
      withResources(resources): { nextcloud+: { mariaDbInitContainer+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { nextcloud+: { mariaDbInitContainer+: { resources+: resources } } },
      withSecurityContext(securityContext): { nextcloud+: { mariaDbInitContainer+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { nextcloud+: { mariaDbInitContainer+: { securityContext+: securityContext } } },
    },
    objectStore: {
      s3: {
        secretKeys: {
          // Default: `""`
          withAccessKey(accessKey): { nextcloud+: { objectStore+: { s3+: { secretKeys+: { accessKey: accessKey } } } } },
          // Default: `""`
          withBucket(bucket): { nextcloud+: { objectStore+: { s3+: { secretKeys+: { bucket: bucket } } } } },
          // Default: `""`
          withHost(host): { nextcloud+: { objectStore+: { s3+: { secretKeys+: { host: host } } } } },
          // Default: `""`
          withSecretKey(secretKey): { nextcloud+: { objectStore+: { s3+: { secretKeys+: { secretKey: secretKey } } } } },
          // Default: `""`
          withSseCKey(sseCKey): { nextcloud+: { objectStore+: { s3+: { secretKeys+: { sse_c_key: sseCKey } } } } },
        },
        // Default: `""`
        withAccessKey(accessKey): { nextcloud+: { objectStore+: { s3+: { accessKey: accessKey } } } },
        // Default: `false`
        withAutoCreate(autoCreate): { nextcloud+: { objectStore+: { s3+: { autoCreate: autoCreate } } } },
        // Default: `""`
        withBucket(bucket): { nextcloud+: { objectStore+: { s3+: { bucket: bucket } } } },
        // Default: `false`
        withEnabled(enabled): { nextcloud+: { objectStore+: { s3+: { enabled: enabled } } } },
        // Default: `""`
        withExistingSecret(existingSecret): { nextcloud+: { objectStore+: { s3+: { existingSecret: existingSecret } } } },
        // Default: `""`
        withHost(host): { nextcloud+: { objectStore+: { s3+: { host: host } } } },
        // Default: `false`
        withLegacyAuth(legacyAuth): { nextcloud+: { objectStore+: { s3+: { legacyAuth: legacyAuth } } } },
        // Default: `"443"`
        withPort(port): { nextcloud+: { objectStore+: { s3+: { port: port } } } },
        // Default: `""`
        withPrefix(prefix): { nextcloud+: { objectStore+: { s3+: { prefix: prefix } } } },
        // Default: `"eu-west-1"`
        withRegion(region): { nextcloud+: { objectStore+: { s3+: { region: region } } } },
        // Default: `""`
        withSecretKey(secretKey): { nextcloud+: { objectStore+: { s3+: { secretKey: secretKey } } } },
        withSecretKeys(secretKeys): { nextcloud+: { objectStore+: { s3+: { secretKeys: secretKeys } } } },
        // **Note:** This function merges passed data with existing values
        withSecretKeysMixin(secretKeys): { nextcloud+: { objectStore+: { s3+: { secretKeys+: secretKeys } } } },
        // Default: `""`
        withSseCKey(sseCKey): { nextcloud+: { objectStore+: { s3+: { sse_c_key: sseCKey } } } },
        // Default: `true`
        withSsl(ssl): { nextcloud+: { objectStore+: { s3+: { ssl: ssl } } } },
        // Default: `"STANDARD"`
        withStorageClass(storageClass): { nextcloud+: { objectStore+: { s3+: { storageClass: storageClass } } } },
        // Default: `false`
        withUsePathStyle(usePathStyle): { nextcloud+: { objectStore+: { s3+: { usePathStyle: usePathStyle } } } },
      },
      swift: {
        project: {
          // Default: `"Default"`
          withDomain(domain): { nextcloud+: { objectStore+: { swift+: { project+: { domain: domain } } } } },
          // Default: `""`
          withName(name): { nextcloud+: { objectStore+: { swift+: { project+: { name: name } } } } },
        },
        user: {
          // Default: `"Default"`
          withDomain(domain): { nextcloud+: { objectStore+: { swift+: { user+: { domain: domain } } } } },
          // Default: `""`
          withName(name): { nextcloud+: { objectStore+: { swift+: { user+: { name: name } } } } },
          // Default: `""`
          withPassword(password): { nextcloud+: { objectStore+: { swift+: { user+: { password: password } } } } },
        },
        // Default: `false`
        withAutoCreate(autoCreate): { nextcloud+: { objectStore+: { swift+: { autoCreate: autoCreate } } } },
        // Default: `""`
        withContainer(container): { nextcloud+: { objectStore+: { swift+: { container: container } } } },
        // Default: `false`
        withEnabled(enabled): { nextcloud+: { objectStore+: { swift+: { enabled: enabled } } } },
        withProject(project): { nextcloud+: { objectStore+: { swift+: { project: project } } } },
        // **Note:** This function merges passed data with existing values
        withProjectMixin(project): { nextcloud+: { objectStore+: { swift+: { project+: project } } } },
        // Default: `""`
        withRegion(region): { nextcloud+: { objectStore+: { swift+: { region: region } } } },
        // Default: `"swift"`
        withService(service): { nextcloud+: { objectStore+: { swift+: { service: service } } } },
        // Default: `""`
        withUrl(url): { nextcloud+: { objectStore+: { swift+: { url: url } } } },
        withUser(user): { nextcloud+: { objectStore+: { swift+: { user: user } } } },
        // **Note:** This function merges passed data with existing values
        withUserMixin(user): { nextcloud+: { objectStore+: { swift+: { user+: user } } } },
      },
      withS3(s3): { nextcloud+: { objectStore+: { s3: s3 } } },
      // **Note:** This function merges passed data with existing values
      withS3Mixin(s3): { nextcloud+: { objectStore+: { s3+: s3 } } },
      withSwift(swift): { nextcloud+: { objectStore+: { swift: swift } } },
      // **Note:** This function merges passed data with existing values
      withSwiftMixin(swift): { nextcloud+: { objectStore+: { swift+: swift } } },
    },
    openmetrics: {
      // Transforms each element using the function f.
      mapAllowedClients(f): { nextcloud+: { openmetrics+: { allowedClients: std.map(f, super.allowedClients) } } },
      withAllowedClients(allowedClients): { nextcloud+: { openmetrics+: { allowedClients: if std.isArray(v=allowedClients) then allowedClients else [allowedClients] } } },
      // **Note:** This function appends passed data to existing values
      withAllowedClientsMixin(allowedClients): { nextcloud+: { openmetrics+: { allowedClients+: if std.isArray(v=allowedClients) then allowedClients else [allowedClients] } } },
    },
    persistence: {
      withSubPath(subPath): { nextcloud+: { persistence+: { subPath: subPath } } },
    },
    postgreSqlInitContainer: {
      redisInitContainer: {
        withResources(resources): { nextcloud+: { postgreSqlInitContainer+: { redisInitContainer+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { nextcloud+: { postgreSqlInitContainer+: { redisInitContainer+: { resources+: resources } } } },
      },
      withRedisInitContainer(redisInitContainer): { nextcloud+: { postgreSqlInitContainer+: { redisInitContainer: redisInitContainer } } },
      // **Note:** This function merges passed data with existing values
      withRedisInitContainerMixin(redisInitContainer): { nextcloud+: { postgreSqlInitContainer+: { redisInitContainer+: redisInitContainer } } },
      withResources(resources): { nextcloud+: { postgreSqlInitContainer+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { nextcloud+: { postgreSqlInitContainer+: { resources+: resources } } },
      withSecurityContext(securityContext): { nextcloud+: { postgreSqlInitContainer+: { securityContext: securityContext } } },
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { nextcloud+: { postgreSqlInitContainer+: { securityContext+: securityContext } } },
    },
    strategy: {
      // Default: `"Recreate"`
      withType(type): { nextcloud+: { strategy+: { type: type } } },
    },
    withConfigs(configs): { nextcloud+: { configs: configs } },
    // **Note:** This function merges passed data with existing values
    withConfigsMixin(configs): { nextcloud+: { configs+: configs } },
    // Default: `80`
    withContainerPort(containerPort): { nextcloud+: { containerPort: containerPort } },
    // Default: `"/var/www/html/data"`
    withDatadir(datadir): { nextcloud+: { datadir: datadir } },
    withDefaultConfigs(defaultConfigs): { nextcloud+: { defaultConfigs: defaultConfigs } },
    // **Note:** This function merges passed data with existing values
    withDefaultConfigsMixin(defaultConfigs): { nextcloud+: { defaultConfigs+: defaultConfigs } },
    withExistingSecret(existingSecret): { nextcloud+: { existingSecret: existingSecret } },
    // **Note:** This function merges passed data with existing values
    withExistingSecretMixin(existingSecret): { nextcloud+: { existingSecret+: existingSecret } },
    withExtraEnv(extraEnv): { nextcloud+: { extraEnv: extraEnv } },
    withExtraInitContainers(extraInitContainers): { nextcloud+: { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraInitContainersMixin(extraInitContainers): { nextcloud+: { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] } },
    withExtraSidecarContainers(extraSidecarContainers): { nextcloud+: { extraSidecarContainers: if std.isArray(v=extraSidecarContainers) then extraSidecarContainers else [extraSidecarContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraSidecarContainersMixin(extraSidecarContainers): { nextcloud+: { extraSidecarContainers+: if std.isArray(v=extraSidecarContainers) then extraSidecarContainers else [extraSidecarContainers] } },
    withExtraVolumeMounts(extraVolumeMounts): { nextcloud+: { extraVolumeMounts: extraVolumeMounts } },
    withExtraVolumes(extraVolumes): { nextcloud+: { extraVolumes: extraVolumes } },
    withHooks(hooks): { nextcloud+: { hooks: hooks } },
    // **Note:** This function merges passed data with existing values
    withHooksMixin(hooks): { nextcloud+: { hooks+: hooks } },
    // Default: `"nextcloud.kube.home"`
    withHost(host): { nextcloud+: { host: host } },
    withMail(mail): { nextcloud+: { mail: mail } },
    // **Note:** This function merges passed data with existing values
    withMailMixin(mail): { nextcloud+: { mail+: mail } },
    withMariaDbInitContainer(mariaDbInitContainer): { nextcloud+: { mariaDbInitContainer: mariaDbInitContainer } },
    // **Note:** This function merges passed data with existing values
    withMariaDbInitContainerMixin(mariaDbInitContainer): { nextcloud+: { mariaDbInitContainer+: mariaDbInitContainer } },
    withObjectStore(objectStore): { nextcloud+: { objectStore: objectStore } },
    // **Note:** This function merges passed data with existing values
    withObjectStoreMixin(objectStore): { nextcloud+: { objectStore+: objectStore } },
    withOpenmetrics(openmetrics): { nextcloud+: { openmetrics: openmetrics } },
    // **Note:** This function merges passed data with existing values
    withOpenmetricsMixin(openmetrics): { nextcloud+: { openmetrics+: openmetrics } },
    // Default: `"changeme"`
    withPassword(password): { nextcloud+: { password: password } },
    withPersistence(persistence): { nextcloud+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { nextcloud+: { persistence+: persistence } },
    withPhpConfigs(phpConfigs): { nextcloud+: { phpConfigs: phpConfigs } },
    // **Note:** This function merges passed data with existing values
    withPhpConfigsMixin(phpConfigs): { nextcloud+: { phpConfigs+: phpConfigs } },
    withPodSecurityContext(podSecurityContext): { nextcloud+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { nextcloud+: { podSecurityContext+: podSecurityContext } },
    withPostgreSqlInitContainer(postgreSqlInitContainer): { nextcloud+: { postgreSqlInitContainer: postgreSqlInitContainer } },
    // **Note:** This function merges passed data with existing values
    withPostgreSqlInitContainerMixin(postgreSqlInitContainer): { nextcloud+: { postgreSqlInitContainer+: postgreSqlInitContainer } },
    // priority class for nextcloud. Overrides .Values.priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { nextcloud+: { priorityClassName: priorityClassName } },
    withSecurityContext(securityContext): { nextcloud+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { nextcloud+: { securityContext+: securityContext } },
    withStrategy(strategy): { nextcloud+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { nextcloud+: { strategy+: strategy } },
    withTrustedDomains(trustedDomains): { nextcloud+: { trustedDomains: if std.isArray(v=trustedDomains) then trustedDomains else [trustedDomains] } },
    // **Note:** This function appends passed data to existing values
    withTrustedDomainsMixin(trustedDomains): { nextcloud+: { trustedDomains+: if std.isArray(v=trustedDomains) then trustedDomains else [trustedDomains] } },
    // Default: `0`
    withUpdate(update): { nextcloud+: { update: update } },
    // Default: `"admin"`
    withUsername(username): { nextcloud+: { username: username } },
  },
  nginx: {
    config: {
      headers: {
        // Default: `"no-referrer"`
        withReferrerPolicy(referrerPolicy): { nginx+: { config+: { headers+: { 'Referrer-Policy': referrerPolicy } } } },
        // HSTS settings WARNING: Only add the preload option once you read about the consequences in https://hstspreload.org/. This option will add the domain to a hardcoded list that is shipped in all major browsers and getting removed from this list could take several months. Example: "Strict-Transport-Security": "max-age=15768000; includeSubDomains; preload;"
        //
        // Default: `""`
        withStrictTransportSecurity(strictTransportSecurity): { nginx+: { config+: { headers+: { 'Strict-Transport-Security': strictTransportSecurity } } } },
        // Default: `"nosniff"`
        withXContentTypeOptions(xContentTypeOptions): { nginx+: { config+: { headers+: { 'X-Content-Type-Options': xContentTypeOptions } } } },
        // Default: `"SAMEORIGIN"`
        withXFrameOptions(xFrameOptions): { nginx+: { config+: { headers+: { 'X-Frame-Options': xFrameOptions } } } },
        // Default: `"none"`
        withXPermittedCrossDomainPolicies(xPermittedCrossDomainPolicies): { nginx+: { config+: { headers+: { 'X-Permitted-Cross-Domain-Policies': xPermittedCrossDomainPolicies } } } },
        // Default: `"noindex, nofollow"`
        withXRobotsTag(xRobotsTag): { nginx+: { config+: { headers+: { 'X-Robots-Tag': xRobotsTag } } } },
        // Default: `"1; mode=block"`
        withXXSSProtection(xXSSProtection): { nginx+: { config+: { headers+: { 'X-XSS-Protection': xXSSProtection } } } },
      },
      withCustom(custom): { nginx+: { config+: { custom: custom } } },
      // Default: `true`
      withDefault(default): { nginx+: { config+: { default: default } } },
      withHeaders(headers): { nginx+: { config+: { headers: headers } } },
      // **Note:** This function merges passed data with existing values
      withHeadersMixin(headers): { nginx+: { config+: { headers+: headers } } },
      // Default: `"# set max upload size\nclient_max_body_size 512M;\nclient_body_timeout 300s;\nfastcgi_buffers 64 4K;\nfastcgi_read_time...`
      withServerBlockCustom(serverBlockCustom): { nginx+: { config+: { serverBlockCustom: serverBlockCustom } } },
    },
    image: {
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { nginx+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"docker.io"`
      withRegistry(registry): { nginx+: { image+: { registry: registry } } },
      // Default: `"library/nginx"`
      withRepository(repository): { nginx+: { image+: { repository: repository } } },
      // Default: `"alpine"`
      withTag(tag): { nginx+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraEnv(f): { nginx+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapIpFamilies(f): { nginx+: { ipFamilies: std.map(f, super.ipFamilies) } },
    withConfig(config): { nginx+: { config: config } },
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { nginx+: { config+: config } },
    // Default: `80`
    withContainerPort(containerPort): { nginx+: { containerPort: containerPort } },
    // Default: `false`
    withEnabled(enabled): { nginx+: { enabled: enabled } },
    withExtraEnv(extraEnv): { nginx+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { nginx+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withImage(image): { nginx+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { nginx+: { image+: image } },
    withIpFamilies(ipFamilies): { nginx+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { nginx+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withResources(resources): { nginx+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { nginx+: { resources+: resources } },
    withSecurityContext(securityContext): { nginx+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { nginx+: { securityContext+: securityContext } },
  },
  persistence: {
    nextcloudData: {
      // Default: `"ReadWriteOnce"`
      withAccessMode(accessMode): { persistence+: { nextcloudData+: { accessMode: accessMode } } },
      withAnnotations(annotations): { persistence+: { nextcloudData+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { persistence+: { nextcloudData+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { persistence+: { nextcloudData+: { enabled: enabled } } },
      // If defined, use a hostPath volume for nextcloud data rather than a dynamically defined PVC.
      withHostPath(hostPath): { persistence+: { nextcloudData+: { hostPath: hostPath } } },
      withLabels(labels): { persistence+: { nextcloudData+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { persistence+: { nextcloudData+: { labels+: labels } } },
      // Default: `"8Gi"`
      withSize(size): { persistence+: { nextcloudData+: { size: size } } },
      withSubPath(subPath): { persistence+: { nextcloudData+: { subPath: subPath } } },
    },
    // Default: `"ReadWriteOnce"`
    withAccessMode(accessMode): { persistence+: { accessMode: accessMode } },
    withAnnotations(annotations): { persistence+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistence+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    // If defined, use a hostPath volume for nextcloud data rather than a dynamically defined PVC.
    withHostPath(hostPath): { persistence+: { hostPath: hostPath } },
    withLabels(labels): { persistence+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { persistence+: { labels+: labels } },
    withNextcloudData(nextcloudData): { persistence+: { nextcloudData: nextcloudData } },
    // **Note:** This function merges passed data with existing values
    withNextcloudDataMixin(nextcloudData): { persistence+: { nextcloudData+: nextcloudData } },
    // Default: `"8Gi"`
    withSize(size): { persistence+: { size: size } },
  },
  phpClientHttpsFix: {
    // Default: `false`
    withEnabled(enabled): { phpClientHttpsFix+: { enabled: enabled } },
    // Default: `"https"`
    withProtocol(protocol): { phpClientHttpsFix+: { protocol: protocol } },
  },
  postgresql: {
    global: {
      postgresql: {
        auth: {
          secretKeys: {
            // Default: `""`
            withAdminPasswordKey(adminPasswordKey): { postgresql+: { global+: { postgresql+: { auth+: { secretKeys+: { adminPasswordKey: adminPasswordKey } } } } } },
            // Default: `""`
            withReplicationPasswordKey(replicationPasswordKey): { postgresql+: { global+: { postgresql+: { auth+: { secretKeys+: { replicationPasswordKey: replicationPasswordKey } } } } } },
            // Default: `""`
            withUserPasswordKey(userPasswordKey): { postgresql+: { global+: { postgresql+: { auth+: { secretKeys+: { userPasswordKey: userPasswordKey } } } } } },
          },
          // Default: `"nextcloud"`
          withDatabase(database): { postgresql+: { global+: { postgresql+: { auth+: { database: database } } } } },
          // Default: `""`
          withExistingSecret(existingSecret): { postgresql+: { global+: { postgresql+: { auth+: { existingSecret: existingSecret } } } } },
          // Default: `"changeme"`
          withPassword(password): { postgresql+: { global+: { postgresql+: { auth+: { password: password } } } } },
          withSecretKeys(secretKeys): { postgresql+: { global+: { postgresql+: { auth+: { secretKeys: secretKeys } } } } },
          // **Note:** This function merges passed data with existing values
          withSecretKeysMixin(secretKeys): { postgresql+: { global+: { postgresql+: { auth+: { secretKeys+: secretKeys } } } } },
          // Default: `"nextcloud"`
          withUsername(username): { postgresql+: { global+: { postgresql+: { auth+: { username: username } } } } },
        },
        withAuth(auth): { postgresql+: { global+: { postgresql+: { auth: auth } } } },
        // **Note:** This function merges passed data with existing values
        withAuthMixin(auth): { postgresql+: { global+: { postgresql+: { auth+: auth } } } },
      },
      withPostgresql(postgresql): { postgresql+: { global+: { postgresql: postgresql } } },
      // **Note:** This function merges passed data with existing values
      withPostgresqlMixin(postgresql): { postgresql+: { global+: { postgresql+: postgresql } } },
    },
    image: {
      // Default: `"docker.io"`
      withRegistry(registry): { postgresql+: { image+: { registry: registry } } },
      // Default: `"bitnamilegacy/postgresql"`
      withRepository(repository): { postgresql+: { image+: { repository: repository } } },
    },
    primary: {
      persistence: {
        // Default: `false`
        withEnabled(enabled): { postgresql+: { primary+: { persistence+: { enabled: enabled } } } },
      },
      withPersistence(persistence): { postgresql+: { primary+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { postgresql+: { primary+: { persistence+: persistence } } },
    },
    // Default: `false`
    withEnabled(enabled): { postgresql+: { enabled: enabled } },
    withGlobal(global): { postgresql+: { global: global } },
    // **Note:** This function merges passed data with existing values
    withGlobalMixin(global): { postgresql+: { global+: global } },
    withImage(image): { postgresql+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { postgresql+: { image+: image } },
    withPrimary(primary): { postgresql+: { primary: primary } },
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { postgresql+: { primary+: primary } },
  },
  prometheus: {
    rules: {
      defaults: {
        // Add Default Rules
        //
        // Default: `true`
        withEnabled(enabled): { prometheus+: { rules+: { defaults+: { enabled: enabled } } } },
        // Filter on metrics on alerts (default just for this helm-chart)
        //
        // Default: `""`
        withFilter(filter): { prometheus+: { rules+: { defaults+: { filter: filter } } } },
        // Label on the rules (the severity is already set)
        withLabels(labels): { prometheus+: { rules+: { defaults+: { labels: labels } } } },
        // Label on the rules (the severity is already set)
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { prometheus+: { rules+: { defaults+: { labels+: labels } } } },
      },
      // Transforms each element using the function f.
      mapAdditionalRules(f): { prometheus+: { rules+: { additionalRules: std.map(f, super.additionalRules) } } },
      // Add own Rules to Prometheus Rules
      withAdditionalRules(additionalRules): { prometheus+: { rules+: { additionalRules: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      // Add own Rules to Prometheus Rules
      //
      // **Note:** This function appends passed data to existing values
      withAdditionalRulesMixin(additionalRules): { prometheus+: { rules+: { additionalRules+: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } },
      withDefaults(defaults): { prometheus+: { rules+: { defaults: defaults } } },
      // **Note:** This function merges passed data with existing values
      withDefaultsMixin(defaults): { prometheus+: { rules+: { defaults+: defaults } } },
      // Deploy Prometheus Rules (Alerts) for the exporter
      //
      // Default: `false`
      withEnabled(enabled): { prometheus+: { rules+: { enabled: enabled } } },
      // Label on Prometheus Rules CRD Manifest
      withLabels(labels): { prometheus+: { rules+: { labels: labels } } },
      // Label on Prometheus Rules CRD Manifest
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { prometheus+: { rules+: { labels+: labels } } },
    },
    serviceMonitor: {
      // Default: `false`
      withEnabled(enabled): { prometheus+: { serviceMonitor+: { enabled: enabled } } },
      // Default: `"30s"`
      withInterval(interval): { prometheus+: { serviceMonitor+: { interval: interval } } },
      // Default: `""`
      withJobLabel(jobLabel): { prometheus+: { serviceMonitor+: { jobLabel: jobLabel } } },
      withLabels(labels): { prometheus+: { serviceMonitor+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { prometheus+: { serviceMonitor+: { labels+: labels } } },
      // Default: `""`
      withNamespace(namespace): { prometheus+: { serviceMonitor+: { namespace: namespace } } },
      withNamespaceSelector(namespaceSelector): { prometheus+: { serviceMonitor+: { namespaceSelector: namespaceSelector } } },
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { prometheus+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
    },
    withRules(rules): { prometheus+: { rules: rules } },
    // **Note:** This function merges passed data with existing values
    withRulesMixin(rules): { prometheus+: { rules+: rules } },
    withServiceMonitor(serviceMonitor): { prometheus+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { prometheus+: { serviceMonitor+: serviceMonitor } },
  },
  rbac: {
    serviceaccount: {
      withAnnotations(annotations): { rbac+: { serviceaccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { rbac+: { serviceaccount+: { annotations+: annotations } } },
      // Default: `true`
      withCreate(create): { rbac+: { serviceaccount+: { create: create } } },
      // Default: `"nextcloud-serviceaccount"`
      withName(name): { rbac+: { serviceaccount+: { name: name } } },
    },
    // Default: `false`
    withEnabled(enabled): { rbac+: { enabled: enabled } },
    withServiceaccount(serviceaccount): { rbac+: { serviceaccount: serviceaccount } },
    // **Note:** This function merges passed data with existing values
    withServiceaccountMixin(serviceaccount): { rbac+: { serviceaccount+: serviceaccount } },
  },
  readinessProbe: {
    // Default: `true`
    withEnabled(enabled): { readinessProbe+: { enabled: enabled } },
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    // Default: `10`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  redis: {
    auth: {
      // Default: `true`
      withEnabled(enabled): { redis+: { auth+: { enabled: enabled } } },
      // Default: `""`
      withExistingSecret(existingSecret): { redis+: { auth+: { existingSecret: existingSecret } } },
      // Default: `""`
      withExistingSecretPasswordKey(existingSecretPasswordKey): { redis+: { auth+: { existingSecretPasswordKey: existingSecretPasswordKey } } },
      // Default: `"changeme"`
      withPassword(password): { redis+: { auth+: { password: password } } },
    },
    global: {
      // Default: `""`
      withStorageClass(storageClass): { redis+: { global+: { storageClass: storageClass } } },
    },
    image: {
      // Default: `"docker.io"`
      withRegistry(registry): { redis+: { image+: { registry: registry } } },
      // Default: `"bitnamilegacy/redis"`
      withRepository(repository): { redis+: { image+: { repository: repository } } },
    },
    master: {
      persistence: {
        // Default: `true`
        withEnabled(enabled): { redis+: { master+: { persistence+: { enabled: enabled } } } },
      },
      withPersistence(persistence): { redis+: { master+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { redis+: { master+: { persistence+: persistence } } },
    },
    replica: {
      persistence: {
        // Default: `true`
        withEnabled(enabled): { redis+: { replica+: { persistence+: { enabled: enabled } } } },
      },
      withPersistence(persistence): { redis+: { replica+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { redis+: { replica+: { persistence+: persistence } } },
    },
    withAuth(auth): { redis+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { redis+: { auth+: auth } },
    // Default: `false`
    withEnabled(enabled): { redis+: { enabled: enabled } },
    withGlobal(global): { redis+: { global: global } },
    // **Note:** This function merges passed data with existing values
    withGlobalMixin(global): { redis+: { global+: global } },
    withImage(image): { redis+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { redis+: { image+: image } },
    withMaster(master): { redis+: { master: master } },
    // **Note:** This function merges passed data with existing values
    withMasterMixin(master): { redis+: { master+: master } },
    withReplica(replica): { redis+: { replica: replica } },
    // **Note:** This function merges passed data with existing values
    withReplicaMixin(replica): { redis+: { replica+: replica } },
  },
  service: {
    // use additional annotation on service for nextcloud
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // use additional annotation on service for nextcloud
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    withNodePort(nodePort): { service+: { nodePort: nodePort } },
    // Default: `8080`
    withPort(port): { service+: { port: port } },
    // Set this to "ClientIP" to make sure that connections from the same client are passed to the same Nextcloud pod each time.
    //
    // Default: `""`
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    withSessionAffinityConfig(sessionAffinityConfig): { service+: { sessionAffinityConfig: sessionAffinityConfig } },
    // **Note:** This function merges passed data with existing values
    withSessionAffinityConfigMixin(sessionAffinityConfig): { service+: { sessionAffinityConfig+: sessionAffinityConfig } },
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  startupProbe: {
    // Default: `false`
    withEnabled(enabled): { startupProbe+: { enabled: enabled } },
    // Default: `30`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withCollabora(collabora): { collabora: collabora },
  // **Note:** This function merges passed data with existing values
  withCollaboraMixin(collabora): { collabora+: collabora },
  withCronjob(cronjob): { cronjob: cronjob },
  // **Note:** This function merges passed data with existing values
  withCronjobMixin(cronjob): { cronjob+: cronjob },
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  withDeploymentLabels(deploymentLabels): { deploymentLabels: deploymentLabels },
  // **Note:** This function merges passed data with existing values
  withDeploymentLabelsMixin(deploymentLabels): { deploymentLabels+: deploymentLabels },
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  withExternalDatabase(externalDatabase): { externalDatabase: externalDatabase },
  // **Note:** This function merges passed data with existing values
  withExternalDatabaseMixin(externalDatabase): { externalDatabase+: externalDatabase },
  withExternalRedis(externalRedis): { externalRedis: externalRedis },
  // **Note:** This function merges passed data with existing values
  withExternalRedisMixin(externalRedis): { externalRedis+: externalRedis },
  // Allows users to inject additional Kubernetes manifests (YAML) to be rendered with the release. Could either be a list or a map If a map, each key is the name of the manifest. If an array, each item is a manifest, which can be a string (YAML block) or a YAML object. Each item should be a string containing valid YAML. Example: extraManifests: - | apiVersion: traefik.containo.us/v1alpha1 kind: Middleware metadata: name: my-middleware spec: ... - | apiVersion: traefik.containo.us/v1alpha1 kind: IngressRoute metadata: name: my-ingressroute spec: ... Or as a map: extraManifests: my-middleware: apiVersion: traefik.containo.us/v1alpha1 kind: Middleware metadata: name: my-middleware spec: ... my-ingressroute: apiVersion: traefik.containo.us/v1alpha1 kind: IngressRoute metadata: name: my-ingressroute spec: ...
  withExtraManifests(extraManifests): { extraManifests: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Allows users to inject additional Kubernetes manifests (YAML) to be rendered with the release. Could either be a list or a map If a map, each key is the name of the manifest. If an array, each item is a manifest, which can be a string (YAML block) or a YAML object. Each item should be a string containing valid YAML. Example: extraManifests: - | apiVersion: traefik.containo.us/v1alpha1 kind: Middleware metadata: name: my-middleware spec: ... - | apiVersion: traefik.containo.us/v1alpha1 kind: IngressRoute metadata: name: my-ingressroute spec: ... Or as a map: extraManifests: my-middleware: apiVersion: traefik.containo.us/v1alpha1 kind: Middleware metadata: name: my-middleware spec: ... my-ingressroute: apiVersion: traefik.containo.us/v1alpha1 kind: IngressRoute metadata: name: my-ingressroute spec: ...
  //
  // **Note:** This function appends passed data to existing values
  withExtraManifestsMixin(extraManifests): { extraManifests+: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withHpa(hpa): { hpa: hpa },
  // **Note:** This function merges passed data with existing values
  withHpaMixin(hpa): { hpa+: hpa },
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImaginary(imaginary): { imaginary: imaginary },
  // **Note:** This function merges passed data with existing values
  withImaginaryMixin(imaginary): { imaginary+: imaginary },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withInternalDatabase(internalDatabase): { internalDatabase: internalDatabase },
  // **Note:** This function merges passed data with existing values
  withInternalDatabaseMixin(internalDatabase): { internalDatabase+: internalDatabase },
  withLifecycle(lifecycle): { lifecycle: lifecycle },
  // **Note:** This function merges passed data with existing values
  withLifecycleMixin(lifecycle): { lifecycle+: lifecycle },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withMariadb(mariadb): { mariadb: mariadb },
  // **Note:** This function merges passed data with existing values
  withMariadbMixin(mariadb): { mariadb+: mariadb },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNextcloud(nextcloud): { nextcloud: nextcloud },
  // **Note:** This function merges passed data with existing values
  withNextcloudMixin(nextcloud): { nextcloud+: nextcloud },
  withNginx(nginx): { nginx: nginx },
  // **Note:** This function merges passed data with existing values
  withNginxMixin(nginx): { nginx+: nginx },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  withPhpClientHttpsFix(phpClientHttpsFix): { phpClientHttpsFix: phpClientHttpsFix },
  // **Note:** This function merges passed data with existing values
  withPhpClientHttpsFixMixin(phpClientHttpsFix): { phpClientHttpsFix+: phpClientHttpsFix },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPostgresql(postgresql): { postgresql: postgresql },
  // **Note:** This function merges passed data with existing values
  withPostgresqlMixin(postgresql): { postgresql+: postgresql },
  // Priority class for pods. This is the _default_ priority class for pods created by this deployment - it may be overridden by more specific instances of priorityClassName - e.g. cronjob.cronjob.priorityClassName
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withPrometheus(prometheus): { prometheus: prometheus },
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  withRedis(redis): { redis: redis },
  // **Note:** This function merges passed data with existing values
  withRedisMixin(redis): { redis+: redis },
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // for nextcloud pod @deprecated Use `nextcloud.podSecurityContext` instead
  withSecurityContext(securityContext): { securityContext: securityContext },
  // for nextcloud pod @deprecated Use `nextcloud.podSecurityContext` instead
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Nextcloud pod topologySpreadConstraints
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Nextcloud pod topologySpreadConstraints
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
}
