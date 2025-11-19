# IAC-NEW-BANK
IAC for deployed new bank app
# Despliegue Automático del Proyecto
## Flujo de Despliegue CI/CD

Push a rama principal / dev
        │
        ▼
  GitHub Actions CI/CD
        │
        ├── Test & Build Frontend (Next.js)
        │        │
        │        ▼
        │    Deploy a S3 / CloudFront
        │
        ├── Deploy Lambdas (Backend)
        │        │
        │        ▼
        │   API Gateway integrado
        │
        └── Despliegue Infraestructura con Terraform
                 │
                 ▼
             AWS Resources
          - DynamoDB
          - Roles IAM
          - Otros servicios

Este proyecto incluye:

- **Frontend:** Aplicación REACT-Next.js.
- **Backend:** Dos Lambdas para gestión de usuarios y productos NODE.JS.
- **Infraestructura en AWS:** DynamoDB, API Gateway, roles IAM, etc., gestionados con Terraform.

## Flujo de Despliegue

El despliegue está completamente automatizado mediante **GitHub Actions**:

1. Cada **push** a las ramas configuradas dispara el pipeline.
2. El pipeline construye y despliega automáticamente:
   - Frontend a AWS (S3 / CloudFront).
   - Backend (funciones Lambda).
   - Infraestructura necesaria en AWS.
3. Garantiza que el código y la infraestructura estén sincronizados, evitando errores manuales.

## Beneficios

- Despliegue confiable y automático con un solo push.
- Separación clara entre frontend y backend.
- Infraestructura gestionada como código.
- Escalable y confiable en AWS.

---
