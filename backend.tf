###############################################################################
# Estado remoto en S3 (situación "antes" de la migración).
#
# Sustituye el nombre del bucket por la salida `bucket_name` de `s3-backend/`
# y haz commit + push de este fichero ANTES de ejecutar tfm: `tfm core clone`
# clona el repositorio desde GitHub y `tfm core getstate` usa este backend
# para descargar el estado.
#
# Tras la migración, `tfm core remove-backend` elimina este bloque en una rama
# nueva (update-backend-AAAAMMDD). Debe estar en la RAÍZ del repositorio: tfm
# solo crea esa rama si encuentra el backend en un .tf de la raíz.
###############################################################################

terraform {
  backend "s3" {
    bucket       = "tf-migrate-example-state-credible-hyena"
    key          = "tf-migrate-example/ec2/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true # Bloqueo nativo de S3 (Terraform 1.10+), sin DynamoDB.
  }
}
