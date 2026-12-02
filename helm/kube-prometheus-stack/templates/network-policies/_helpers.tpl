{{- define "giantswarm.cnp.fromAlloyMetrics" -}}
- fromEndpoints:
    - matchLabels:
        io.kubernetes.pod.namespace: kube-system
        app.kubernetes.io/name: alloy
        app.kubernetes.io/instance: alloy-metrics
{{- end -}}

{{- define "giantswarm.np.egressKubeAPIServer" -}}
- ports:
    - port: 443
      protocol: TCP
    - port: 6443
      protocol: TCP
{{- end -}}
