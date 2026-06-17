provider "google" {
  project = "proyecto-gcp-evaluacion"
  region  = "us-central1"
}

# 1. El almacén para guardar la imagen de Docker
resource "google_artifact_registry_repository" "repo_docker" {
  location      = "us-central1"
  repository_id = "repo-app-krediya"
  format        = "DOCKER"
}

# 2. El servicio de Cloud Run para correr la aplicación
resource "google_cloud_run_v2_service" "servicio_app" {
  name     = "servicio-krediya-app"
  location = "us-central1"

  template {
    containers {
      image = "us-central1-docker.pkg.dev/proyecto-gcp-evaluacion/repo-app-krediya/mi-app:latest"
      
      ports {
        container_port = 8080
      }
    }
  }
}