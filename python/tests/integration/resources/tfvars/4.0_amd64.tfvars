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

history_server_image = "ghcr.io/canonical/charmed-spark@sha256:0505173879d2ed4ab103d860364aa759f13d7a29de33c89de02d47d431c54125"
# rev30, spark-version: 4.0.2, release date 23/06/2026
integration_hub_image = "ghcr.io/canonical/spark-integration-hub@sha256:0a13097c10bcb245801b3c0040b8a83123274a3351e7ae25f983dfefab233973"
# rev13, release date 19/03/2026
kyuubi_image = "ghcr.io/canonical/charmed-spark-kyuubi@sha256:533273d788cb9726586b5cf5297ee670b018e40e137bcf8f34f661b6fe74544a"
# rev25, spark-version: 4.0.2, kyuubi-version: 1.11.1, release date 23/06/2026

kyuubi_users_image = 200 # 16/stable, rev927
metastore_image    = 200 # 16/stable, rev927
zookeeper_image    = 34  # 3/stable, rev78

istio_k8s_platform = "microk8s"
istio_k8s_revision = 45
