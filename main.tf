###############################################################################
# Root main.tf
# Orquesta todos los módulos en envs/dev
# Este archivo queda ligero: no crea recursos directamente
###############################################################################

# Variables locales para facilitar el paso a los módulos
locals {
  tags = {
    Project = var.project
    Env     = var.env
  }
}

# Incluye el módulo de infra que se encuentra en envs/dev
module "infra" {
  source = "./envs/dev"

  project                  = var.project
  env                      = var.env
  lambda_artifacts_bucket  = var.lambda_artifacts_bucket
  aws_region               = var.aws_region
  tags                     = local.tags
}
