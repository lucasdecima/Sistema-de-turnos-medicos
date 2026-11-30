variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "repositorio_github" {
  description = "Repositorio autorizado, con el formato dueño/nombre"
  type        = string
}

variable "registry_repositorio" {
  description = "ID del repositorio de Artifact Registry donde se suben las imágenes"
  type        = string
}

# Cuenta de servicio que usan los despliegues
resource "google_service_account" "despliegue" {
  account_id   = "github-despliegue"
  display_name = "Despliegues desde GitHub Actions"
}

# Pool y provider: confían en los tokens que emite GitHub Actions
resource "google_iam_workload_identity_pool" "github" {
  workload_identity_pool_id = "github-pool"
  display_name              = "GitHub Actions"
}

resource "google_iam_workload_identity_pool_provider" "github" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-provider"
  display_name                       = "GitHub OIDC"

  attribute_mapping = {
    "google.subject"             = "assertion.sub"
    "attribute.repository"       = "assertion.repository"
    "attribute.repository_owner" = "assertion.repository_owner"
  }

  # Solo acepta tokens de ESTE repositorio. Cualquier otro es rechazado.
  attribute_condition = "assertion.repository == '${var.repositorio_github}'"

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}

# Permite que el repositorio use la cuenta de servicio
resource "google_service_account_iam_member" "github_usa_la_cuenta" {
  service_account_id = google_service_account.despliegue.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github.name}/attribute.repository/${var.repositorio_github}"
}

# Permisos de la cuenta de servicio: desplegar en GKE y subir imágenes SOLO a nuestro registro
resource "google_project_iam_member" "gke" {
  project = var.project_id
  role    = "roles/container.developer"
  member  = "serviceAccount:${google_service_account.despliegue.email}"
}

resource "google_artifact_registry_repository_iam_member" "subir_imagenes" {
  project    = var.project_id
  location   = var.region
  repository = var.registry_repositorio
  role       = "roles/artifactregistry.writer"
  member     = "serviceAccount:${google_service_account.despliegue.email}"
}

output "workload_identity_provider" {
  value = google_iam_workload_identity_pool_provider.github.name
}

output "service_account" {
  value = google_service_account.despliegue.email
}
