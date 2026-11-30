###############################################################################
# Estado remoto en S3 (situación "antes" de la migración).
#
# Sustituye REPLACE_ME por la salida `bucket_name` de `s3-backend/` y haz
# commit de este fichero ANTES de ejecutar `tf-migrate prepare`.
#
# `tf-migrate execute` reemplazará este bloque `backend "s3"` por un bloque
# `cloud` apuntando al workspace de HCP Terraform (en la rama hcp-migrate-main).
###############################################################################

terraform {
  backend "s3" {
    bucket       = "tf-migrate-example-state-credible-hyena"
    key          = "tf-migrate-example/ec2/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true # Bloqueo nativo de S3 (Terraform >= 1.10), sin DynamoDB.
  }
}
