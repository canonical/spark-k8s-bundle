history_server_revision  = 165   # 3/edge        TODO: use stable
integration_hub_revision = 185   # 3/edge        TODO: use stable
kyuubi_revision          = 262   # 3.4/edge      TODO: use stable  
kyuubi_users_revision    = 925   # 14/stable
metastore_revision       = 925   # 14/stable
zookeeper_revision       = 78    # 3/stable
data_integrator_revision = 362   # latest/stable, 24.04
s3_revision              = 544   # 2/stable
ssc_revision             = 586   # 1/stable, 24.04
azure_storage_revision   = 282   # 1/stable

history_server_image = "ghcr.io/canonical/charmed-spark@sha256:35a9d553afc99fd9ef5722a88c235711a496ed0ecb13373356e82b95dd87314f"
# spark-version: 3.4.4, release date 10/12/2026
integration_hub_image = "ghcr.io/canonical/spark-integration-hub@sha256:606a65212791c656d20ee37e5142cbe69a934036c3c0e5efd786ba7a77ab579e"
# rev24, release date 23/11/2026
kyuubi_image = "ghcr.io/canonical/charmed-spark-kyuubi@sha256:e2790cd6c2bb682b079f6beaef301a5ec55ca7eb5ae2dc9693ec0993c6bbbd0c"
# rev24, spark-version: 3.4.4, kyuubi-version: 1.10.3, release date 10/12/2026

kyuubi_users_image = 201 # 14/stable, rev925
metastore_image    = 201 # 14/stable, rev925
zookeeper_image    = 34  # 3/stable, rev78

istio_k8s_platform = "microk8s"
istio_k8s_revision = 45