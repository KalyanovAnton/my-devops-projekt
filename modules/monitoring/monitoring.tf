resource "kubernetes_namespace_v1" "monitoring" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "kube_prometheus_stack" {
  name       = "prometheus"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  namespace  = kubernetes_namespace_v1.monitoring.metadata[0].name

  # Встановлюємо admin-пароль для Grafana
  set {
    name  = "grafana.adminPassword"
    value = var.grafana_admin_password
  }

  # Увімкнути/налаштувати автоматичне виявлення дашбордів
  set {
    name  = "grafana.sidecar.dashboards.enabled"
    value = "true"
  }
}