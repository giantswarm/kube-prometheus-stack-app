{{- define "giantswarm.cnp.fromScrapers" -}}
- fromEndpoints:
    - matchLabels:
        io.kubernetes.pod.namespace: kube-system
        app.kubernetes.io/name: alloy
        app.kubernetes.io/instance: alloy-metrics
    {{- if dig "prometheus" "enabled" true (index .Values "kube-prometheus-stack") }}
    - matchLabels:
        io.kubernetes.pod.namespace: {{ .Release.Namespace }}
        app.kubernetes.io/name: prometheus
    {{- end }}
{{- end -}}

{{- define "giantswarm.np.egressKubeAPIServer" -}}
- ports:
    - port: 443
      protocol: TCP
    - port: 6443
      protocol: TCP
{{- end -}}
