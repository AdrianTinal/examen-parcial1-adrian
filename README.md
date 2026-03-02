# Examen Parcial 1 - Pipeline CI/CD (Adrián)

## Descripción
Este repositorio contiene una aplicación web construida con Next.js y un pipeline de Integración y Despliegue Continuo (CI/CD) usando GitHub Actions. El objetivo es automatizar el lanzamiento de esta aplicación hacia una infraestructura DMZ en AWS (ECR y ECS Fargate) creada previamente con Terraform.

## Contenido
* **Aplicación Next.js:** Código fuente de la aplicación con un mensaje distintivo.
* **Dockerfile:** Instrucciones para empaquetar la aplicación y exponerla en el puerto 80.
* **Pipeline (`.github/workflows/deploy.yml`):** Flujo automatizado que construye la imagen Docker, la sube al registro ECR (`repo-contenedor-adrian`) y fuerza la actualización del servicio en el clúster Fargate (`cluster-fargate-adrian`).

## Instrucciones de Uso
1. Subir este código a un repositorio en GitHub.
2. Ir a la pestaña **Settings** > **Secrets and variables** > **Actions** del repositorio.
3. Crear dos *Repository secrets* con las credenciales de AWS:
   * `AWS_ACCESS_KEY_ID`: [Tu Access Key]
   * `AWS_SECRET_ACCESS_KEY`: [Tu Secret Key]
4. Asegurarse de que la infraestructura de Terraform (Tarea 2) esté desplegada y activa en AWS.
5. Hacer un *commit* y un *push* a la rama `main` o `master`.
6. Ir a la pestaña **Actions** en GitHub para ver el progreso del despliegue.
7. Al finalizar, abrir la URL del Balanceador de Carga (ALB) en el navegador para ver la aplicación actualizada con el mensaje "Hola Mundo de Adrián".