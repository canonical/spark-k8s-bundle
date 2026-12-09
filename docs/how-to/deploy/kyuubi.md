---
myst:
  html_meta:
    description: "How-to guide for deploying Charmed Apache Kyuubi on Kubernetes with Juju for serverless SQL queries on data lakes with Apache Spark."
---

(how-to-deploy-kyuubi)=
# Deploy Charmed Apache Kyuubi

Charmed Apache Spark can work with [Apache Kyuubi](https://kyuubi.apache.org/),
which is a distributed and multi-tenant gateway to provide serverless SQL on datalakes.
The following guide is to set up Apache Kyuubi for running SQL queries with Charmed Apache Spark.

## Prerequisites

To continue, make sure that you have a properly set up Charmed Apache Spark K8s environment with
[Juju](https://documentation.ubuntu.com/juju/3.6/).

See the [How to set up K8s environment](how-to-deploy-environment) guide for instructions on
how to set up with different cloud providers and follow the
[Environment setup](/tutorial/1-environment-setup) page in our Tutorial to set up a service account.

## Initial setup

Add a new Juju model:

```bash
juju add-model kyuubi
```

Deploy the Apache Kyuubi charm:

```bash
juju deploy kyuubi-k8s --trust --channel=4.0/stable
```

```{note}
We also offer `4.0` and `3.4` track to run Apache Spark 4.0 and 3.4 workloads respectively.
Please make sure to use the correct track for the version of Apache Spark that you'd like to use.
```

Open a new terminal window/tab and run the following for a persistent view of the model status:

```bash
watch -c juju status --color
```

Wait for the `kyuubi-k8s` app to have the `blocked` status.

Get back to the previous terminal, then deploy the `spark-integration-hub-k8s`:

```bash
juju deploy spark-integration-hub-k8s --trust --channel=3/stable
```

Wait for it to initialize (change its status from `waiting` to `active`) and integrate the two charms:

```bash
juju integrate kyuubi-k8s spark-integration-hub-k8s
```

You should see the `blocked` status with the `Missing Object Storage backend` message.

## Object storage setup

Kyuubi currently supports two mutually-exclusive backends for the object storage:

* S3-compatible storage
* Azure DataLake storage

Please see the following sections for guidance on how to configure each.

### S3

For S3-compliant storage, deploy [S3 integrator](https://charmhub.io/s3-integrator) from channel `2/stable`:

```bash
juju deploy s3-integrator --channel 2/stable
```

Create a Juju secret that contains the S3 access key and secret key:

```bash
juju add-secret s3-creds access-key=<ACCESS-KEY> secret-key=<SECRET-KEY>
```

Make note of the output of the `juju add-secret` command; this is the secret URI for the added secret that we will need
in the next step. The output should look something similar to the following:

```text
secret:jem6a4josup6rui0g2q0
```

Grant the Juju secret that was created just now to the `s3-integrator` app:

```bash
juju grant-secret s3-creds s3-integrator
```

Configure S3 integrator to use your S3 object storage by setting up endpoint address, bucket, path to folder, and credentials. Use the secret URI from the previous step as the value for the `credentials` config.

```bash
juju config s3-integrator endpoint=<ADDRESS> bucket=<BUCKET-NAME> path=<FOLDER-NAME> credentials=<SECRET-URI-FROM-PREVIOUS-STEP>
```

Once properly configured, the `s3-integrator` app should go to an active and idle state. Now it's time to integrate the `s3-integrator` charm:

```bash
juju integrate s3-integrator spark-integration-hub-k8s
```

> [!NOTE]  
> If the `region` is not configured in the `s3-integrator` charm before integrating it with `spark-integration-hub-k8s` charm, the `spark-integration-hub-k8s` charm uses `us-east-1` as the region to send requests to S3.

After that, `kyuubi-k8s` app becomes blocked with the `Missing authentication database relation` message.

### Azure DataLake

For Azure DataLake storage, deploy [Azure storage integrator](https://charmhub.io/azure-storage-integrator) from channel `1/stable`:

```bash
juju deploy azure-storage-integrator --channel 1/stable
```

Create a Juju secret containing the Azure Storage account secret key.

```bash
juju add-secret azure-storage-secret secret-key=XXXXXXX
```

Make note of the output of the `juju add-secret` command; this is the secret URI for the added secret that we will need
in the next step. The output should look something similar to the following:

```text
secret:jem6a4josup6rui0g2q0
```

Grant the Juju secret that was created just now to the `azure-storage-integrator` app:

```bash
juju grant-secret azure-storage-secret azure-storage-integrator
```

Configure the charm to use the newly added secret (secret id is displayed in the `add-secret` command's output) to access your Azure DataLake storage account and container:

```bash
juju config azure-storage-integrator credentials=<secret-id-from-previous-step>
juju config azure-storage-integrator storage-account=XXXX container=XXXX
```

And finally integrate it with the integration hub:

```bash
juju integrate spark-integration-hub-k8s azure-storage-integrator
```

After that, `kyuubi-k8s` app becomes blocked with the `Missing authentication database relation` message.

## Authentication database setup

For the Apache Kyuubi to work with Charmed Apache Spark, it needs a `postgresql-k8s` charm deployed and serve as its authentication database.

Deploy and integrate the `postgresql-k8s` charm:

```bash
juju deploy postgresql-k8s --channel=16/stable --trust kyuubi-users
juju integrate kyuubi-k8s:auth-db kyuubi-users
```

Wait for all statuses to become `active`.

(how-to-deploy-kyuubi-connect)=
## Connect

Expose the `kyuubi-k8s` app for external connection:

```bash
juju config kyuubi-k8s expose-external=loadbalancer
```

Integrate with `data-integrator` to create a new user:

```bash
juju deploy data-integrator --channel=latest/stable --config database-name=clientdb
juju integrate kyuubi-k8s data-integrator
```

Get Apache Kyuubi connection details:

```bash
juju run data-integrator/leader get-credentials
```

Finally, use the external endpoint address and database credentials from the previous step to connect with your JDBC-compliant tool of choice:

```bash
beeline -u <ENDPOINT> -n <USERNAME> -p <PASSWORD>
```

### Connection example

For example, you can use the beeline tool that is a part of the Apache Kyuubi charm.
We recommend deploying a new, dedicated Apache Kyuubi app for that:

```bash
juju deploy kyuubi-k8s --channel=4.0/stable --trust beeline
```

```{note}
Please make sure to use the correct track for the version of Apache Spark that you'd like to use.
For instance, if you want to use Apache Spark 4.0, you should deploy the charm from track 4.0 instead.
```

Wait for the new app to become `blocked`, but don't integrate it to anything.
Instead, open its SSH terminal, enter bash, and run the beeline tool from inside:

```bash
juju ssh --container=kyuubi beeline/0 bash
/opt/kyuubi/bin/beeline -u jdbc:hive2://10.41.189.148:10009/ -n relation_id_11 -p 06yJY5OkhcxVhQ0C
```

Wait a few minutes for the Apache Kyuubi to start.
You will see log output with `Pending` phase while Kubernetes pods are starting:

```text
25/05/27 18:29:05 INFO LoggingPodStatusWatcherImpl: Application status for spark-7244f14bac9e4e3f9c505143f4dce374 (phase: Pending)
```

After the initialisation is complete, you will get the Beeline version and prompt:

```text
Connected to: Spark SQL (version 4.0.2)
Driver: Kyuubi Project Hive JDBC Client (version 1.10.3)
Beeline version 1.10.3 by Apache Kyuubi
0: jdbc:hive2://10.41.189.148:10009/> 
```

You can run your SQL commands now, for example:

```sql
create database abc;
use abc;
create table users (id int);
insert into users values (1);
select * from users;
```

## Metastore

To make Apache Kyuubi units stateless, we need to set up external storage for metadata, or metastore.

Deploy a new instance of `postgresql-k8s` charm for the metastore:

```bash
juju deploy postgresql-k8s --trust --channel=16/stable metastore
```

Now integrate Apache Kyuubi app with the metastore:

```bash
juju integrate kyuubi-k8s:metastore-db metastore
```

## High availability

For high availability, add more units for the Apache Kyuubi app:

```bash
juju scale-application kyuubi-k8s 3
```

Now the application is blocked, as it requires Apache ZooKeeper to work in a multi-node mode.
Deploy and integrate the Apache ZooKeeper charm:

```bash
juju deploy zookeeper-k8s --channel=3/stable --trust -n 1
juju integrate kyuubi-k8s zookeeper-k8s
```

Wait for all the units of the `kyuubi-k8s` application to become active.
