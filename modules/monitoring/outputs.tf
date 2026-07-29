output "grafana_admin_password" {
  description = "Пароль адміністратора Grafana"
  value       = var.grafana_admin_password
  sensitive   = true
}

output "grafana_service_name" {
  description = "Назва Kubernetes-сервісу для Grafana"
  value       = helm_release.kube_prometheus_stack.name
}

output "monitoring_namespace" {
  description = "Namespace, у якому розгорнуто моніторинг"
  value       = kubernetes_namespace_v1.monitoring.metadata[0].name
}