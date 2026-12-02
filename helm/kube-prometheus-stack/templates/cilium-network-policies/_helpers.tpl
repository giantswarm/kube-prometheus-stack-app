{{- define "giantswarm.cnp.fromAlloyMetrics" -}}
- fromEndpoints:
    - matchLabels:
        io.kubernetes.pod.namespace: kube-system
        app.kubernetes.io/name: alloy
        app.kubernetes.io/instance: alloy-metrics
{{- end -}}
