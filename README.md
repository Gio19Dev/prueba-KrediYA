# Prueba Técnica - Giovanni - KrediYA

Hola. En este repositorio comparto la solución que desarrollé para cubrir los puntos de la prueba técnica. Decidí optar por esta arquitectura para demostrar de manera clara que lo propuesto cumple con el requerimiento de forma directa, sin meter complejidades innecesarias y asegurando que cada pieza funcione bien con las demás.


# Servicios en GCP

Mi meta fue mantener la solución simple, limpia y apegada a lo que pide el negocio (desplegar rápido y sin gastar de más):

* **Google Artifact Registry:** Lo consideré porque es el lugar nativo y más directo en GCP para guardar la imagen de Docker que genera el proyecto, manteniéndola privada y lista para usarse.
* **Google Cloud Run:** Opté por este servicio porque es Serverless. En lugar de meterme en la complicación de configurar servidores virtuales (Compute Engine) o un clúster de Kubernetes, Cloud Run me permite levantar el contenedor en segundos, escala solo y no genera costos si nadie está usando la aplicación.

# Estrucutra Dockerfile

Para el contenedor, decidí usar la imagen base `node:20-alpine`. Elegí **Alpine** porque es una versión sumamente ligera y limpia; esto hace que la imagen pese muy poco, se compile rápido localmente y suba a la nube en un instante sin arrastrar archivos innecesarios. Además, configuré el puerto `8080` que es el estándar que Cloud Run busca por defecto para exponer la app.


# Estructura del repositorio

Organicé los entregables de forma ordenada para que se puedan revisar fácilmente:
* `server.js`: El código básico de mi servidor en Node.js para hacer la prueba de conectividad.
* `Dockerfile`: Mi configuración para empaquetar y aligerar la aplicación.
* `main.tf`: El archivo de Terraform donde declaré formalmente el registro y el servicio de Cloud Run.
* `.github/workflows/deploy.yml`: El flujo conceptual de CI/CD para automatizar los pasos en GitHub Actions.


# Comandos para replicar las pruebas

# Ejecución local con Docker:
```bash
# Construir la imagen localmente
docker build -t app-krediya .

# Ejecutar el contenedor en el puerto 8080
docker run -p 8080:8080 app-krediya

# Evidencias:
A. Aplicación corriendo en Docker
B. Acceso vía localhost
C. Validación Terraform
