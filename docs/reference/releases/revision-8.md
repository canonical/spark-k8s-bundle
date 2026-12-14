---
myst:
  html_meta:
    description: "Release notes for Charmed Apache Spark revision 8 featuring LDAP authentication support and experimental support for ambient mesh"
---

(reference-releases-revision-8)=

# Charmed Apache Spark (revision 8\)

December 17th, 2026

We’re excited to announce a new stable release for Charmed Apache Spark.

This release most notably brings LDAP authentication for Kyuubi, experimental support for ambient mesh on the complete solution and an improved security posture, with charms and workloads running as a non-root user.

**Breaking changes:** Charmed Apache Kyuubi must now be integrated with Apache ZooKeeper, including in single-unit deployments ([\#366](https://github.com/canonical/kyuubi-k8s-operator/pull/366)).
To do an in-place upgrade, first deploy `zookeeper-k8s` with `juju deploy zookeeper-k8s --channel 3/stable` (3/edge for ARM64 support) and integrate with `juju integrate zookeeper-k8s kyuubi-k8s`. For multi-unit deployments, follow the [upgrade guide](how-to-apache-kyuubi-upgrade).
The guide does not cover single-unit deployments.
For single-unit deployments, run `juju refresh kyuubi-k8s --channel 3.5/stable`.

Charmhub: [`kyuubi-k8s`](https://charmhub.io/kyuubi-k8s?channel=3.5/stable) - [`spark-history-server-k8s`](https://charmhub.io/spark-history-server-k8s?channel=3/stable) - [`spark-integration-hub-k8s`](https://charmhub.io/spark-integration-hub-k8s?channel=3/stable) \| [Docs](https://canonical.com/data/spark/docs/3.5/) \| [Deploy guide](https://canonical.com/data/spark/docs/3.5/how-to/deploy/) \| [System requirements](https://canonical.com/data/spark/docs/3.5/reference/requirements/)

## Enhancements

This release includes general enhancements across the solution, as well as to the individual components, as follows.

### Apache Kyuubi

- \[MISC\] Add CODEOWNERS file ([\#278](https://github.com/canonical/kyuubi-k8s-operator/pull/278))
- \[PRA-340\] feat: Support for LDAP authentication Kyuubi charm ([\#281](https://github.com/canonical/kyuubi-k8s-operator/pull/281))
- \[PRA-353\] Add dependency minimum release age and update charm libraries (3.5) ([\#282](https://github.com/canonical/kyuubi-k8s-operator/pull/282))
- \[PRA-354\] Migrate and improve renovate config (3.5) ([\#285](https://github.com/canonical/kyuubi-k8s-operator/pull/285))
- \[PRA-366\] feat: run charm and workload as non-root user ([\#322](https://github.com/canonical/kyuubi-k8s-operator/pull/322))
- \[MISC\] Bump data platform workflow to v51; update release token ([\#325](https://github.com/canonical/kyuubi-k8s-operator/pull/325))
- \[PRA-406\] feat: Add Kyuubi charm to ambient service mesh ([\#328](https://github.com/canonical/kyuubi-k8s-operator/pull/328))
- \[PRA-407\] Bump Pydantic to v2 and bump charm libraries to newer versions ([\#329](https://github.com/canonical/kyuubi-k8s-operator/pull/329))
- \[PRA-436\] Add additional tests in Kyuubi for service mesh ([\#352](https://github.com/canonical/kyuubi-k8s-operator/pull/352))
- \[MISC\] Run refresh test against latest stable revision and pin image ([\#355](https://github.com/canonical/kyuubi-k8s-operator/pull/355))
- Renovate: update Python and charm dependencies, OCI resources, build tools and GitHub Actions; pin dependencies and maintain lock files ([\#251](https://github.com/canonical/kyuubi-k8s-operator/pull/251), [\#263](https://github.com/canonical/kyuubi-k8s-operator/pull/263), [\#264](https://github.com/canonical/kyuubi-k8s-operator/pull/264), [\#265](https://github.com/canonical/kyuubi-k8s-operator/pull/265), [\#266](https://github.com/canonical/kyuubi-k8s-operator/pull/266), [\#267](https://github.com/canonical/kyuubi-k8s-operator/pull/267), [\#268](https://github.com/canonical/kyuubi-k8s-operator/pull/268), [\#269](https://github.com/canonical/kyuubi-k8s-operator/pull/269), [\#289](https://github.com/canonical/kyuubi-k8s-operator/pull/289), [\#292](https://github.com/canonical/kyuubi-k8s-operator/pull/292), [\#298](https://github.com/canonical/kyuubi-k8s-operator/pull/298), [\#299](https://github.com/canonical/kyuubi-k8s-operator/pull/299), [\#300](https://github.com/canonical/kyuubi-k8s-operator/pull/300), [\#301](https://github.com/canonical/kyuubi-k8s-operator/pull/301), [\#306](https://github.com/canonical/kyuubi-k8s-operator/pull/306), [\#320](https://github.com/canonical/kyuubi-k8s-operator/pull/320), [\#338](https://github.com/canonical/kyuubi-k8s-operator/pull/338), [\#339](https://github.com/canonical/kyuubi-k8s-operator/pull/339), [\#340](https://github.com/canonical/kyuubi-k8s-operator/pull/340), [\#341](https://github.com/canonical/kyuubi-k8s-operator/pull/341), [\#362](https://github.com/canonical/kyuubi-k8s-operator/pull/362), [\#373](https://github.com/canonical/kyuubi-k8s-operator/pull/373), [\#374](https://github.com/canonical/kyuubi-k8s-operator/pull/374), [\#375](https://github.com/canonical/kyuubi-k8s-operator/pull/375), [\#376](https://github.com/canonical/kyuubi-k8s-operator/pull/376), [\#396](https://github.com/canonical/kyuubi-k8s-operator/pull/396), [\#398](https://github.com/canonical/kyuubi-k8s-operator/pull/398), [\#402](https://github.com/canonical/kyuubi-k8s-operator/pull/402))

### Apache Spark History Server

- \[MISC\] Add a CODEOWNERS file ([\#194](https://github.com/canonical/spark-history-server-k8s-operator/pull/194))
- \[PRA-353\] Add a minimum dependency release age and update charm libraries ([\#195](https://github.com/canonical/spark-history-server-k8s-operator/pull/195))
- \[PRA-354\] Migrate and improve the Renovate configuration ([\#196](https://github.com/canonical/spark-history-server-k8s-operator/pull/196))
- \[PRA-366\] Enforce non-root user compliance ([\#214](https://github.com/canonical/spark-history-server-k8s-operator/pull/214))
- \[PRA-396\] Add the History Server charm to the ambient service mesh ([\#219](https://github.com/canonical/spark-history-server-k8s-operator/pull/219))
- \[PRA-452\] Migrate tests to the k8s snap and expand Concierge setup ([\#245](https://github.com/canonical/spark-history-server-k8s-operator/pull/245))
- General updates of Python and charm dependencies and lock-file maintenance ([\#190](https://github.com/canonical/spark-history-server-k8s-operator/pull/190), [\#191](https://github.com/canonical/spark-history-server-k8s-operator/pull/191), [\#193](https://github.com/canonical/spark-history-server-k8s-operator/pull/193), [\#206](https://github.com/canonical/spark-history-server-k8s-operator/pull/206), [\#209](https://github.com/canonical/spark-history-server-k8s-operator/pull/209), [\#210](https://github.com/canonical/spark-history-server-k8s-operator/pull/210), [\#221](https://github.com/canonical/spark-history-server-k8s-operator/pull/221), [\#230](https://github.com/canonical/spark-history-server-k8s-operator/pull/230), [\#231](https://github.com/canonical/spark-history-server-k8s-operator/pull/231), [\#234](https://github.com/canonical/spark-history-server-k8s-operator/pull/234), [\#239](https://github.com/canonical/spark-history-server-k8s-operator/pull/239), [\#241](https://github.com/canonical/spark-history-server-k8s-operator/pull/241), [\#246](https://github.com/canonical/spark-history-server-k8s-operator/pull/246), [\#249](https://github.com/canonical/spark-history-server-k8s-operator/pull/249), [\#252](https://github.com/canonical/spark-history-server-k8s-operator/pull/252), [\#253](https://github.com/canonical/spark-history-server-k8s-operator/pull/253), [\#256](https://github.com/canonical/spark-history-server-k8s-operator/pull/256))
- General updates of the History Server image, CI workflows and GitHub Actions ([\#188](https://github.com/canonical/spark-history-server-k8s-operator/pull/188), [\#192](https://github.com/canonical/spark-history-server-k8s-operator/pull/192), [\#208](https://github.com/canonical/spark-history-server-k8s-operator/pull/208), [\#223](https://github.com/canonical/spark-history-server-k8s-operator/pull/223), [\#240](https://github.com/canonical/spark-history-server-k8s-operator/pull/240))

### Spark Integration Hub

- \[MISC\] Add a CODEOWNERS file ([\#225](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/225))
- \[PRA-353\] Add a minimum dependency release age ([\#226](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/226))
- \[MISC\] Upgrade data\_models to v1 and Pydantic to v2 ([\#227](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/227))
- \[PRA-354\] Migrate and improve the Renovate configuration ([\#228](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/228))
- \[PRA-366\] Add non-root user compliance ([\#236](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/236))
- \[MISC\] Refactor integration-test helpers into reusable modules ([\#241](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/241))
- \[PRA-435\] Add Spark workloads to the Istio ambient mesh ([\#242](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/242))
- \[MISC\] Add a test for deletion of authorization policies ([\#245](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/245))
- \[PRA-440\] Replace MicroK8s with the k8s snap in tests ([\#246](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/246))
- \[MISC\] Upgrade spark8t to 1.6.0 ([\#250](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/250))
- \[MISC\] Set the test example JAR version to 3.5.9 ([\#258](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/258))
- General updates of Python and charm dependencies and lock-file maintenance ([\#221](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/221), [\#222](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/222), [\#224](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/224), [\#229](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/229), [\#230](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/230), [\#231](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/231), [\#232](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/232), [\#233](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/233), [\#234](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/234), [\#238](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/238), [\#239](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/239), [\#248](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/248), [\#249](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/249), [\#251](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/251), [\#254](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/254), [\#255](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/255), [\#257](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/257))
- General updates of the Integration Hub image, CI workflows and GitHub Actions ([\#218](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/218), [\#220](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/220), [\#223](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/223), [\#237](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/237), [\#247](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/247), [\#252](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/252), [\#256](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/256))

### Apache Spark Client snap

- \[MISC\] Add a CODEOWNERS file ([\#186](https://github.com/canonical/spark-client-snap/pull/186))
- \[MISC\] Migrate and improve the Renovate configuration ([\#190](https://github.com/canonical/spark-client-snap/pull/190))
- \[MISC\] Upgrade spark8t through 1.4.1 to 1.6.0 ([\#213](https://github.com/canonical/spark-client-snap/pull/213), [\#223](https://github.com/canonical/spark-client-snap/pull/223))
- \[PRA-442\] Upgrade Apache Spark to 3.5.9-ubuntu2 ([\#228](https://github.com/canonical/spark-client-snap/pull/228))
- General updates of OCI image digests ([\#181](https://github.com/canonical/spark-client-snap/pull/181), [\#195](https://github.com/canonical/spark-client-snap/pull/195), [\#199](https://github.com/canonical/spark-client-snap/pull/199), [\#201](https://github.com/canonical/spark-client-snap/pull/201), [\#212](https://github.com/canonical/spark-client-snap/pull/212), [\#221](https://github.com/canonical/spark-client-snap/pull/221), [\#236](https://github.com/canonical/spark-client-snap/pull/236))
- General updates of CI workflows and GitHub Actions, and dependency pinning ([\#183](https://github.com/canonical/spark-client-snap/pull/183), [\#196](https://github.com/canonical/spark-client-snap/pull/196), [\#202](https://github.com/canonical/spark-client-snap/pull/202), [\#211](https://github.com/canonical/spark-client-snap/pull/211), [\#214](https://github.com/canonical/spark-client-snap/pull/214), [\#222](https://github.com/canonical/spark-client-snap/pull/222), [\#224](https://github.com/canonical/spark-client-snap/pull/224), [\#232](https://github.com/canonical/spark-client-snap/pull/232), [\#233](https://github.com/canonical/spark-client-snap/pull/233))

### Canonical security maintained OCI Images for Apache Spark

- \[PRA-189\] Test environment variable expansion ([\#221](https://github.com/canonical/charmed-spark-rock/pull/221))
- \[MISC\] Configure Renovate and enable it on 4.0/edge ([\#229](https://github.com/canonical/charmed-spark-rock/pull/229), [\#264](https://github.com/canonical/charmed-spark-rock/pull/264))
- \[PRA-331\] Add a .trivyignore file ([\#252](https://github.com/canonical/charmed-spark-rock/pull/252), [\#253](https://github.com/canonical/charmed-spark-rock/pull/253))
- \[MISC\] Add a CODEOWNERS file ([\#255](https://github.com/canonical/charmed-spark-rock/pull/255))
- \[PRA-355\] Rework the Trivy workflow ([\#258](https://github.com/canonical/charmed-spark-rock/pull/258), [\#259](https://github.com/canonical/charmed-spark-rock/pull/259))
- \[PRA-354\] Migrate the Renovate configuration ([\#261](https://github.com/canonical/charmed-spark-rock/pull/261))
- Upgrade the PostgreSQL JDBC dependency through 42.7.12 to 42.7.13 with security updates ([\#262](https://github.com/canonical/charmed-spark-rock/pull/262))
- \[PRA-431\] Override the OCI name for Kyuubi and Jupyter image flavours ([\#279](https://github.com/canonical/charmed-spark-rock/pull/279))
- \[MISC\] Add scheduled test runs ([\#288](https://github.com/canonical/charmed-spark-rock/pull/288))
- \[PRA-442\] Upgrade Apache Spark through 3.5.9 to 3.5.9-ubuntu2 ([\#291](https://github.com/canonical/charmed-spark-rock/pull/291), [\#292](https://github.com/canonical/charmed-spark-rock/pull/292))
- \[PRA-468\] Use Apache Iceberg built from source ([\#300](https://github.com/canonical/charmed-spark-rock/pull/300))
- General updates of GitHub Actions and dependency pinning ([\#270](https://github.com/canonical/charmed-spark-rock/pull/270), [\#272](https://github.com/canonical/charmed-spark-rock/pull/272), [\#284](https://github.com/canonical/charmed-spark-rock/pull/284), [\#294](https://github.com/canonical/charmed-spark-rock/pull/294))

### Charmed Apache Spark Terraform Module

- \[MISC\] Exclude pandas v3 from Renovate updates ([\#299](https://github.com/canonical/spark-k8s-bundle/pull/299))
- \[PRA-353\] Add a minimum dependency release age ([\#311](https://github.com/canonical/spark-k8s-bundle/pull/311))
- \[PRA-354\] Migrate and improve the Renovate configuration ([\#316](https://github.com/canonical/spark-k8s-bundle/pull/316))
- \[PRA-379\] Add a TIOBE scan workflow ([\#352](https://github.com/canonical/spark-k8s-bundle/pull/352))
- \[PRA-438\] Add support for Istio ambient mesh in the Spark bundle ([\#383](https://github.com/canonical/spark-k8s-bundle/pull/383))
- \[MISC\] Enforce .local/bin in the runner PATH ([\#387](https://github.com/canonical/spark-k8s-bundle/pull/387))
- \[MISC\] Extend user acceptance tests to include a meshed scenario ([\#400](https://github.com/canonical/spark-k8s-bundle/pull/400))
- \[PRA-455\] Enable custom log labels from Spark workloads and use different collectors for charms and workloads ([\#401](https://github.com/canonical/spark-k8s-bundle/pull/401))
- \[PRA-482\] Bump component revisions ([\#412](https://github.com/canonical/spark-k8s-bundle/pull/412))
- General updates of Python dependencies and GitHub Actions, dependency pinning and lock-file maintenance ([\#270](https://github.com/canonical/spark-k8s-bundle/pull/270), [\#272](https://github.com/canonical/spark-k8s-bundle/pull/272), [\#278](https://github.com/canonical/spark-k8s-bundle/pull/278), [\#303](https://github.com/canonical/spark-k8s-bundle/pull/303), [\#304](https://github.com/canonical/spark-k8s-bundle/pull/304), [\#360](https://github.com/canonical/spark-k8s-bundle/pull/360), [\#369](https://github.com/canonical/spark-k8s-bundle/pull/369), [\#372](https://github.com/canonical/spark-k8s-bundle/pull/372), [\#404](https://github.com/canonical/spark-k8s-bundle/pull/404), [\#418](https://github.com/canonical/spark-k8s-bundle/pull/418))

## Bug fixes

This release includes the following bug fixes, categorized by component.

### Apache Kyuubi

- \[MISC\] Clean up terminated driver pods ([\#353](https://github.com/canonical/kyuubi-k8s-operator/pull/353))
- \[PRA-448\] Handle TLS data arriving after the upgrade-charm event ([\#365](https://github.com/canonical/kyuubi-k8s-operator/pull/365))
- \[MISC\] Make the ZooKeeper relation mandatory and clean up stale workload engines ([\#366](https://github.com/canonical/kyuubi-k8s-operator/pull/366))
- \[MISC\] Fix refresh errors when using the service mesh ([\#387](https://github.com/canonical/kyuubi-k8s-operator/pull/387))

### Apache Spark History Server

- \[MISC\] Avoid crashes on S3-compatible backends that reject flexible checksums ([\#218](https://github.com/canonical/spark-history-server-k8s-operator/pull/218))
- \[PRA-398\] Refactor charm status handling to cope with transient S3 errors ([\#236](https://github.com/canonical/spark-history-server-k8s-operator/pull/236))
- \[PRA-390\] Fix relative links when using a proxy URL ([\#248](https://github.com/canonical/spark-history-server-k8s-operator/pull/248))

### Spark Integration Hub

- \[MISC\] Mount the S3 truststore secret under /etc/spark8t/conf ([\#235](https://github.com/canonical/spark-integration-hub-k8s-operator/pull/235))

### Canonical security maintained OCI Images for Apache Spark

- \[MISC\] Remove the create-tags argument from the release workflow ([\#232](https://github.com/canonical/charmed-spark-rock/pull/232))
- \[MISC\] Fix Trivy SARIF upload permissions in the reusable workflow chain ([\#247](https://github.com/canonical/charmed-spark-rock/commit/61f1a53))

### Charmed Apache Spark Terraform Module

- \[MISC\] Regroup Python dependency PRs in the Renovate configuration ([\#346](https://github.com/canonical/spark-k8s-bundle/pull/346))
- \[MISC\] Fix COS integration-test helpers to support HTTPS Traefik endpoints ([\#351](https://github.com/canonical/spark-k8s-bundle/pull/351))

## Documentation improvements

- \[PRA-414\] Add testing on PS7 ([\#378](https://github.com/canonical/spark-k8s-bundle/pull/378))
- \[PRA-367\] Add validation on VKS ([\#379](https://github.com/canonical/spark-k8s-bundle/pull/379))

## Security

The following CVEs have been fixed in the new artifacts:

| Component  | Severity | Fixed               |
| :--------- | :------- | :------------------ |
| Spark      | HIGH     | CVE-2025-24970      |
| Spark      | HIGH     | CVE-2025-55163      |
| Spark      | HIGH     | CVE-2026-106451     |
| Spark      | HIGH     | CVE-2026-33871      |
| Spark      | HIGH     | CVE-2026-56819      |
| Spark      | HIGH     | GHSA-xpw8-rcwv-8f8p |
| Spark      | MEDIUM   | CVE-2024-29025      |
| Spark      | MEDIUM   | CVE-2024-47535      |
| Spark      | MEDIUM   | CVE-2025-25193      |
| Spark      | MEDIUM   | CVE-2026-106450     |
| Spark      | MEDIUM   | CVE-2026-106452     |
| Spark      | MEDIUM   | CVE-2026-106453     |
| Spark      | MEDIUM   | CVE-2026-45536      |
| Spark      | MEDIUM   | CVE-2026-47244      |
| Spark      | MEDIUM   | CVE-2026-48043      |
| Spark      | MEDIUM   | CVE-2026-49844      |
| Spark      | MEDIUM   | CVE-2026-50560      |
| Spark      | MEDIUM   | CVE-2026-59900      |
| Spark      | MEDIUM   | CVE-2026-59949      |
| Spark      | LOW      | CVE-2026-106449     |
| Spark      | LOW      | CVE-2026-42578      |
| PostgreSQL | HIGH     | CVE-2026-42198      |
| PostgreSQL | HIGH     | CVE-2026-54291      |

## Compatibility

| Component                   | Hardware architecture | Channel    | Artifact                                                                                                                                                                                                             | Revision | Minimum Juju version | Recommended Juju version |
| --------------------------- | --------------------- | ---------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | -------------------- | ------------------------ |
| Apache Spark History Server | AMD64                 | 3/stable   | [Charmed Apache Spark Image (rev 36\)](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark/1621790980) (Apache Spark version: 3.5.9-ubuntu2)                                                | 165      | v.3.6.13+            | v.3.6.30                 |
| Apache Spark History Server | ARM64                 | 3/stable   | [Charmed Apache Spark Image (rev 36\)](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark/1621790980) (Apache Spark version: 3.5.9-ubuntu2)                                                | 166      | v.3.6.13+            | v.3.6.30                 |
| Spark Integration Hub       | AMD64                 | 3/stable   | [Integration Hub Image (rev 24\)](https://github.com/canonical/spark-integration-hub-rock/pkgs/container/spark-integration-hub/1572260645)                                                                           | 185      | v.3.6.13+            | v.3.6.30                 |
| Spark Integration Hub       | ARM64                 | 3/stable   | [Integration Hub Image (rev 24\)](https://github.com/canonical/spark-integration-hub-rock/pkgs/container/spark-integration-hub/1572260645)                                                                           | 186      | v.3.6.13+            | v.3.6.30                 |
| Apache Kyuubi               | AMD64                 | 3.5/stable | [Charmed Apache Kyuubi Image (rev 38\)](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark-kyuubi/1621802890) (Apache Spark version: 3.5.9-ubuntu2, Apache Kyuubi version: 1.10.3-ubuntu4) | 258      | v.3.6.13+            | v.3.6.30                 |
| Apache Kyuubi               | ARM64                 | 3.5/stable | [Charmed Apache Kyuubi Image (rev 38\)](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark-kyuubi/1621802890)(Apache Spark version: 3.5.9-ubuntu2, Apache Kyuubi version: 1.10.3-ubuntu4)  | 259      | v.3.6.13+            | v.3.6.30                 |
| Apache Spark Client Snap    | AMD64                 | 3.5/stable | [Charmed Apache Spark Image](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark/1621790980) (Apache Spark version: 3.5.9-ubuntu2)                                                          | 263      | N/A                  | N/A                      |
| Apache Spark Client Snap    | ARM64                 | 3.5/stable | [Charmed Apache Spark Image](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark/1621790980) (Apache Spark version: 3.5.9-ubuntu2)                                                          | 264      | N/A                  | N/A                      |
| Charmed Apache Spark        | AMD64                 | N/A        | [Charmed Apache Spark Image](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark/1621790980) (Apache Spark version: 3.5.9-ubuntu2)                                                          | N/A      | N/A                  | N/A                      |
| Charmed Apache Spark        | ARM64                 | N/A        | [Charmed Apache Spark Image](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark/1621790980) (Apache Spark version: 3.5.9-ubuntu2)                                                          | N/A      | N/A                  | N/A                      |
| Charmed Apache Spark (GPU)  | AMD64                 | N/A        | [Charmed Apache Spark GPU Image](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark-gpu/1621831130) (Apache Spark version: 3.5.9-ubuntu2 NVIDIA Spark RAPIDS version: 26.08.1)             | N/A      | N/A                  | N/A                      |
| Charmed Apache Spark (GPU)  | ARM64                 | N/A        | [Charmed Apache Spark GPU Image](https://github.com/canonical/charmed-spark-rock/pkgs/container/charmed-spark-gpu/1621831130) (Apache Spark version: 3.5.9-ubuntu2 NVIDIA Spark RAPIDS version: 26.08.1)             | N/A      | N/A                  | N/A                      |

## Acknowledgements

We are extremely grateful to the Apache Spark and Apache Kyuubi communities for their continuous work, involvement and engagement with open-source to make technologies that process data at scale available to the broader audience.
