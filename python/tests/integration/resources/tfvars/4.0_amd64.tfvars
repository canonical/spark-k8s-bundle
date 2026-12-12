history_server_revision  = 169 # 4/edge        TODO: Use stable revision
integration_hub_revision = 185 # 3/edge        TODO: Use stable revision
kyuubi_revision          = 260 # 4.0/edge      TODO: Use stable revision
kyuubi_users_revision    = 927 # 16/stable
metastore_revision       = 927 # 16/stable
zookeeper_revision       = 78  # 3/stable
data_integrator_revision = 362 # latest/stable, 24.04
s3_revision              = 544 # 2/stable
ssc_revision             = 586 # 1/stable, 24.04
azure_storage_revision   = 282 # 1/stable

history_server_image = "ghcr.io/canonical/charmed-spark@sha256:f10829f4cce61b13e75326c37ca8f995cda47b4042db57e6b54f3805b0a39054"
# rev30, spark-version: 4.0.4, release date 10/12/2026
integration_hub_image = "ghcr.io/canonical/spark-integration-hub@sha256:606a65212791c656d20ee37e5142cbe69a934036c3c0e5efd786ba7a77ab579e"
# rev24, release date 23/11/2026
kyuubi_image = "ghcr.io/canonical/charmed-spark-kyuubi@sha256:c4aaa65e7adbb3c31c79286c07795a89da4f76d4c8bf1ca52ce60270ed0f1b9f"
# rev25, spark-version: 4.0.4, kyuubi-version: 1.11.1, release date 10/12/2026

kyuubi_users_image = 200 # 16/stable, rev927
metastore_image    = 200 # 16/stable, rev927
zookeeper_image    = 34  # 3/stable, rev78

istio_k8s_platform = "microk8s"
istio_k8s_revision = 45