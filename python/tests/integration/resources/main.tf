# Copyright 2026 Canonical Ltd.
# See LICENSE file for licensing details.

terraform {
  required_version = ">=1.0.0"

  required_providers {
    juju = {
      source  = "juju/juju"
      version = ">=1.0.0"
    }
  }
}

variable "create_model" {
  description = "Should terraform create the Juju models? If set to false, assume the models are created by a different mechanism."
  type        = bool
  default     = false
  nullable    = false
}

variable "cos_model_uuid" {
  type    = string
  default = null
}

variable "spark_model_name" {
  type    = string
  default = "spark-test-model"
}

variable "model_uuid" {
  type    = string
  default = null
}
variable "storage_backend" {
  type = string
}

variable "admin_password" {
  type = string
}

variable "kyuubi_config" {
  type = map(any)
}

variable "azure_storage_config" {
  type    = map(any)
  default = {}
}

variable "azure_storage_secret_key" {
  description = "Secret key to the Azure Storage account."
  type        = string
  sensitive   = true
  default     = null
}

variable "s3_config" {
  type    = map(any)
  default = {}
}

variable "s3_access_key" {
  description = "Access key for S3 storage."
  type        = string
  sensitive   = true
  default     = null
}

variable "s3_secret_key" {
  description = "Secret key for S3 storage."
  type        = string
  sensitive   = true
  default     = null
}

variable "tls_private_key" {
  type    = string
  default = null
}

variable "history_server_revision" {
  type        = string
  default     = null
  description = "Revision for the history server"
}

variable "integration_hub_revision" {
  type        = string
  default     = null
  description = "Revision for the integration hub"
}

variable "kyuubi_revision" {
  type        = string
  default     = null
  description = "Revision for Kyuubi"
}

variable "kyuubi_users_revision" {
  type        = string
  default     = null
  description = "Revision for Kyuubi users"
}

variable "metastore_revision" {
  type        = string
  default     = null
  description = "Revision for the metastore"
}

variable "zookeeper_revision" {
  type        = string
  default     = null
  description = "Revision for ZooKeeper"
}

variable "data_integrator_revision" {
  type        = string
  default     = null
  description = "Revision for the data integrator"
}

variable "s3_revision" {
  type        = string
  default     = null
  description = "Revision for S3"
}

variable "ssc_revision" {
  type        = string
  default     = null
  description = "Revision for SSC"
}

variable "azure_storage_revision" {
  type        = string
  default     = null
  description = "Revision for Azure storage"
}

variable "istio_k8s_revision" {
  description = "Revision of the istio-k8s application"
  type        = number
  default     = null
  nullable    = true
}

variable "history_server_image" {
  type        = any
  default     = null
  description = "Image for the history server"
}

variable "integration_hub_image" {
  type        = any
  default     = null
  description = "Image for the integration hub"
}

variable "kyuubi_image" {
  type        = any
  default     = null
  description = "Image for Kyuubi"
}

variable "kyuubi_users_image" {
  type        = string
  default     = null
  description = "Image for Kyuubi users"
}

variable "metastore_image" {
  type        = string
  default     = null
  description = "Image for the metastore"
}

variable "zookeeper_image" {
  type        = string
  default     = null
  description = "Image for ZooKeeper"
}

variable "cos_configuration_revision" {
  type        = string
  default     = null
  description = "Revision for COS configuration"
}

variable "otelcol_revision" {
  type        = string
  default     = null
  description = "Revision for the OpenTelemetry Collector"
}

variable "pushgateway_revision" {
  type        = string
  default     = null
  description = "Revision for the pushgateway"
}

variable "scrape_config_revision" {
  type        = string
  default     = null
  description = "Revision for the scrape configuration"
}

variable "pushgateway_image" {
  type        = string
  default     = null
  description = "Image for the pushgateway"
}

variable "spark_risk" {
  description = "Spark components risk channel"
  type        = string
  default     = "stable"

  validation {
    condition     = contains(["edge", "beta", "candidate", "stable"], var.spark_risk)
    error_message = "'spark_risk' can only take the following value: 'edge', 'beta', 'candidate' or 'stable'."
  }
}

variable "istio_k8s_platform" {
  description = "Platform for the Istio k8s application"
  type        = string
  default     = "microk8s"

  validation {
    condition     = contains(["microk8s", "k8s"], var.istio_k8s_platform)
    error_message = "'istio_k8s_platform' can only take the following value: 'microk8s', or 'k8s'."
  }
}

variable "service_mesh_mode" {
  description = "Service mesh ownership: disabled, managed, or external."
  type        = string
  default     = "disabled"
  nullable    = false

  validation {
    condition     = contains(["disabled", "managed", "external"], var.service_mesh_mode)
    error_message = "service_mesh_mode must be disabled, managed, or external."
  }
}

variable "istio_system_model_uuid" {
  description = "UUID of the existing Juju model into which managed mode deploys istio-k8s; not a reference to an existing Istio deployment."
  type        = string
  default     = null
}

module "cos" {
  count = var.cos_model_uuid == null ? 0 : 1
  # the source is pinned to the last commit on branch track/2 that's still compatible with Juju TF < 1.4.0. 
  # For more details, see this section in cos-lite docs: https://github.com/canonical/observability-stack/blob/track/2/terraform/cos-lite/README.md#provider--100--140
  source       = "git::https://github.com/canonical/observability-stack//terraform/cos-lite?ref=7448dadb996835c1c0ae1d79d2f435992652d410" 
  model_uuid   = var.cos_model_uuid
  internal_tls = false
}

resource "juju_model" "spark" {
  count = (var.model_uuid == null && var.create_model == true) ? 1 : 0
  name  = var.spark_model_name
}

module "spark" {
  depends_on = [juju_model.spark, module.cos]
  source     = "./products/charmed-spark"

  model_uuid   = length(juju_model.spark) != 0 ? juju_model.spark[0].uuid : var.model_uuid
  create_model = var.create_model

  admin_password             = var.admin_password
  azure_storage_config       = var.azure_storage_config
  azure_storage_revision     = var.azure_storage_revision
  azure_storage_secret_key   = var.azure_storage_secret_key
  cos_configuration_revision = var.cos_configuration_revision
  data_integrator_revision   = var.data_integrator_revision
  otelcol_revision           = var.otelcol_revision
  history_server_image       = var.history_server_image
  history_server_revision    = var.history_server_revision
  integration_hub_image      = var.integration_hub_image
  integration_hub_revision   = var.integration_hub_revision
  kyuubi_config              = var.kyuubi_config
  kyuubi_image               = var.kyuubi_image
  kyuubi_revision            = var.kyuubi_revision
  kyuubi_users_image         = var.kyuubi_users_image
  kyuubi_users_revision      = var.kyuubi_users_revision
  kyuubi_users_size          = "500M"
  metastore_image            = var.metastore_image
  metastore_revision         = var.metastore_revision
  metastore_size             = "500M"
  pushgateway_image          = var.pushgateway_image
  pushgateway_revision       = var.pushgateway_revision
  s3_access_key              = var.s3_access_key
  s3_config                  = var.s3_config
  s3_revision                = var.s3_revision
  s3_secret_key              = var.s3_secret_key
  scrape_config_revision     = var.scrape_config_revision
  ssc_revision               = var.ssc_revision
  storage_backend            = var.storage_backend
  tls_private_key            = var.tls_private_key
  zookeeper_image            = var.zookeeper_image
  zookeeper_revision         = var.zookeeper_revision
  zookeeper_units            = 1
  spark_risk                 = var.spark_risk

  service_mesh_mode       = var.service_mesh_mode
  istio_k8s_platform      = var.istio_k8s_platform
  istio_k8s_revision      = var.istio_k8s_revision
  istio_system_model_uuid = var.istio_system_model_uuid

  cos_offers = module.cos != [] ? {
    dashboard = module.cos[0].offers.grafana_dashboards.url
    logging   = module.cos[0].offers.loki_logging.url
    metrics   = module.cos[0].offers.prometheus_receive_remote_write.url
  } : null
}

output "models" {
  value = module.spark.models
}
