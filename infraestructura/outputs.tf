output "cluster" {
  description = "Nombre del clúster de Kubernetes"
  value       = module.kubernetes.nombre
}

output "registro_imagenes" {
  description = "Dirección donde se suben las imágenes Docker"
  value       = module.registry.url
}

output "db_noprod_ip_privada" {
  description = "IP privada de la base no productiva (solo accesible dentro de la red)"
  value       = module.db_noprod.ip_privada
}

output "db_noprod_contrasenas" {
  description = "Contraseñas de los usuarios de QA y UAT. Ver con: terraform output -json db_noprod_contrasenas"
  value       = module.db_noprod.contrasenas_usuarios
  sensitive   = true
}

output "workload_identity_provider" {
  description = "Va en la variable de GitHub WORKLOAD_IDENTITY_PROVIDER"
  value       = module.github.workload_identity_provider
}

output "service_account" {
  description = "Va en la variable de GitHub GCP_SERVICE_ACCOUNT"
  value       = module.github.service_account
}

output "gateway_ip" {
  description = "IP publica del gateway. Sirve para generar el certificado autofirmado y para entrar por https://IP"
  value       = google_compute_global_address.gateway.address
}
