provider "helm" {
  kubernetes = {
    config_path    = "~/.kube/config"
    config_context = "k3d-aula-devops"
  }
}

resource "helm_release" "kube_prometheus_stack" {
  name             = "monitoring"
  repository       = "https://prometheus-community.github.io/helm-charts"
  chart            = "kube-prometheus-stack"
  namespace        = "monitoring"
  create_namespace = true

  set = [
    {
      name  = "grafana.service.type"
      value = "ClusterIP"
    }
  ]

  depends_on = [
    null_resource.k3d_cluster
  ]
}

resource "helm_release" "loki_stack" {
  name             = "loki"
  repository       = "https://grafana.github.io/helm-charts"
  chart            = "loki-stack"
  namespace        = "logging"
  create_namespace = true

  set = [
    {
      name  = "promtail.enabled"
      value = "true"
    },
    {
      name  = "grafana.enabled"
      value = "false"
    },
    {
      name  = "prometheus.enabled"
      value = "false"
    }
  ]

  depends_on = [
    null_resource.k3d_cluster
  ]
}
