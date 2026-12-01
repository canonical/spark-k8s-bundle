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

history_server_image = "ghcr.io/canonical/charmed-spark@sha256:51afea96de6326c5e03e3b1d85a5812a74946e44ebe8ebe0a16527798f024664"
# rev37, spark-version: 4.0.4, release date 23/11/2026
integration_hub_image = "ghcr.io/canonical/spark-integration-hub@sha256:606a65212791c656d20ee37e5142cbe69a934036c3c0e5efd786ba7a77ab579e"
# rev24, release date 23/11/2026
kyuubi_image = "ghcr.io/canonical/charmed-spark-kyuubi@sha256:0ef8dfd61e673d1dac05fe391faa70fc9d855f5a03b022e75da94dd5f404029c"
# rev37, spark-version: 4.0.4, kyuubi-version: 1.11.1, release date 23/11/2026

kyuubi_users_image = 200 # 16/stable, rev927
metastore_image    = 200 # 16/stable, rev927
zookeeper_image    = 34  # 3/stable, rev78
