provider "google" {
  project = "proyecto-gcp-evaluacion KrediYA"
  region  = "us-central1"
}

# 1. Guardar la imagen de Docker
resource "google_artifact_registry_repository" "repo_docker" {
  location      = "us-central1"
  repository_id = "repo-app-evaluacion"
  description   = "Repositorio de imágenes Docker para la prueba técnica - KrediYA"
  format        = "DOCKER"
}

# 2. Desplegar el contenedor en cloud run
resource "google_cloud_run_v2_service" "servicio_app" {
  name     = "servicio-hello-world"
  location = "us-central1"

  template {
    containers {
      image = "us-central1-docker.pkg.dev/proyecto-gcp-evaluacion/repo-app-evaluacion/mi-app:latest"
      
      ports {
        container_port = 8080
      }
    }
  }
}