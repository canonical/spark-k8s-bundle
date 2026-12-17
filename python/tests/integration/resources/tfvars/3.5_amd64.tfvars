history_server_revision  = 165 # 3/edge               TODO: use stable
integration_hub_revision = 185 # 3/edge               TODO: use stable
kyuubi_revision          = 258 # 3.5/edge             TODO: use stable
kyuubi_users_revision    = 925 # 14/stable
metastore_revision       = 925 # 14/stable
zookeeper_revision       = 78  # 3/stable
data_integrator_revision = 362 # latest/stable, 24.04
s3_revision              = 544 # 2/stable
ssc_revision             = 586 # 1/stable, 24.04
azure_storage_revision   = 282 # 1/stable

history_server_image = "ghcr.io/canonical/charmed-spark@sha256:60cf63a8ac9e45c7afd9babe217f3f49ba06907584ebca99e796d53ee12743e5"
# rev36, spark-version: 3.5.9, release date 23/11/2026
integration_hub_image = "ghcr.io/canonical/spark-integration-hub@sha256:606a65212791c656d20ee37e5142cbe69a934036c3c0e5efd786ba7a77ab579e"
# rev24, release date 23/11/2026
kyuubi_image = "ghcr.io/canonical/charmed-spark-kyuubi@sha256:14df86be4d23a3da2ef9a09d420ab9ce11c23370d7e04084d2b9018d21203891"
# rev38, spark-version: 3.5.9, kyuubi-version: 1.10.3, release date 23/11/2026

kyuubi_users_image = 201 # 14/stable, rev925
metastore_image    = 201 # 14/stable, rev925
zookeeper_image    = 34  # 3/stable, rev78

istio_k8s_platform = "microk8s"
istio_k8s_revision = 45
