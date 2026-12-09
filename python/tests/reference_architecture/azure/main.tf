resource "azurerm_resource_group" "rg" {
  name     = var.AZURE_RESOURCE_GROUP
  location = var.AZURE_REGION
}

resource "azurerm_storage_account" "storageaccount" {
  name                     = var.AZURE_STORAGE_ACCOUNT
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "ZRS"
  is_hns_enabled           = "true"
}


resource "azurerm_storage_container" "storagecontainer" {
  name                  = "sparktestcontainer"
  storage_account_name  = azurerm_storage_account.storageaccount.name
  container_access_type = "private"
}


resource "azurerm_storage_blob" "spark-folder" {
  name                   = "spark-events/example.txt"
  storage_account_name   = azurerm_storage_account.storageaccount.name
  storage_container_name = azurerm_storage_container.storagecontainer.name
  type                   = "Block"
  source                 = "./../../integration/resources/example.txt"
}

# Add COS

resource "juju_model" "cos" {
  name       = "cos"
  credential = var.K8S_CREDENTIAL
  cloud {
    name = var.K8S_CLOUD
  }
}

module "cos" {
  # Match the COS version used by the integration test entrypoint.
  source       = "git::https://github.com/canonical/observability-stack//terraform/cos-lite?ref=7448dadb996835c1c0ae1d79d2f435992652d410"
  model_uuid   = juju_model.cos.uuid
  internal_tls = false
}


resource "juju_model" "spark" {
  name       = "spark"
  credential = var.K8S_CREDENTIAL
  cloud {
    name = var.K8S_CLOUD
  }
}

module "spark" {
  depends_on = [azurerm_storage_blob.spark-folder, module.cos]
  source     = "../../../../terraform/products/charmed-spark"

  model_uuid      = juju_model.spark.uuid
  create_model    = false
  storage_backend = "azure_storage"
  # Match the integration suite until Spark charms are available in stable.
  spark_risk = "beta"

  azure_storage_config = {
    container       = azurerm_storage_container.storagecontainer.name
    storage-account = azurerm_storage_account.storageaccount.name
    path            = "spark-events"
    protocol        = "abfss"
  }
  azure_storage_secret_key = azurerm_storage_account.storageaccount.primary_access_key

  # Keep in sync with tests/integration/resources/tfvars/obs_amd64.tfvars.
  cos_configuration_revision = 65
  cos_offers = {
    dashboard = module.cos.offers.grafana_dashboards.url
    metrics   = module.cos.offers.prometheus_receive_remote_write.url
    logging   = module.cos.offers.loki_logging.url
  }
}
