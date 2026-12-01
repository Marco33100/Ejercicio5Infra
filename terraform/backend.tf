# Estado remoto en S3 (cifrado, con versionado). Las credenciales llegan por variables de entorno desde secrets.env.
# shortcut: sin bloqueo de estado, un solo administrador; con Terraform >= 1.10 agregar use_lockfile = true.
terraform {
  backend "s3" {
    bucket  = "ejercicio5-tfstate-marco33100"
    key     = "ejercicio5/terraform.tfstate"
    region  = "us-east-2"
    encrypt = true
  }
}
