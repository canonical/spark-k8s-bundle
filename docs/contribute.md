---
myst:
  html_meta:
    description: "How to contribute to Charmed Apache Spark — report issues, propose changes, develop locally, and build documentation."
---

(contributing)=
# Contribute

We welcome contributions to Charmed Apache Spark, from reporting a problem to changing the code or documentation.

## Report a problem

To report a problem with a documentation page, select **Give feedback** at the top of that page. It opens a new GitHub issue that records which page you came from.

For a bug or problem with the code or package, [open an issue](https://github.com/canonical/spark-k8s-bundle/issues). For proposed features or major changes, see [Before you open a PR](before-you-open-a-pr).

(before-you-open-a-pr)=
## Before you open a PR

If you would like to discuss use cases or a proposed implementation, reach out on the [Analytics Canonical Matrix public channel](https://matrix.to/#/#charmhub-analytics:ubuntu.com) or [Discourse](https://discourse.charmhub.io/).

To make your pull request (PR) easier to review:

- For new features, architectural changes, or major documentation updates, [open an issue](https://github.com/canonical/spark-k8s-bundle/issues) first. Explain your problem with examples and your desired use case, so we can agree on the approach before you or we spend time on its implementation and review.
- Keep your PR focused and consistent with the structure of the codebase. If it contains unrelated changes, open a separate PR for each. Smaller PRs are easier to review and keep a clearer history on the default branch.
- Add or update the relevant documentation and tests in the same PR, or agree with the maintainers to add them later in a dedicated work item. In documentation, use product names as described on the [Trademarks](https://canonical.com/data/spark/docs/latest/explanation/trademarks/) page.
- In your PR description, say what was wrong or missing, why you chose your approach, and how you verified the result (for example, test output or a local docs build).
- Whether you write code or documentation by hand or with AI or other tools, test your changes locally and make sure you can explain how they work during review. PRs raised by contributors not willing to critically understand and discuss changes done by agents will be closed.

All changes require review before being merged. Code review typically examines code quality, test coverage, and the user experience for interacting with the other components of the Charmed Apache Spark solution.

We merge PRs with "Squash and merge", so all the commits in a PR become one commit on the target branch. Separate commits in one PR don't keep changes apart in the history; separate PRs do.

Before you contribute, read and sign the [Canonical contributor agreement](https://ubuntu.com/legal/contributors).

## Developing

`spark-k8s-test` is the Python package in the `python/` folder. It provides utilities and fixtures for writing Charmed Apache Spark tests.

### Install from source

To install the package, checkout the repository:

```bash
git clone https://github.com/canonical/spark-k8s-bundle.git
cd spark-k8s-bundle/python
```

and run

```bash
poetry install
```

We recommend using [Poetry](https://python-poetry.org/) for building and developing the package. For installing Poetry on different platforms, see the [Poetry installation guide](https://python-poetry.org/docs/#installation).

### Set up a development environment

When developing, use a virtual environment to confine the installation of this package and its dependencies. See [`venv`](https://docs.python.org/3/library/venv.html), [`pyenv`](https://github.com/pyenv/pyenv), or [`conda`](https://docs.conda.io/en/latest/) for tools that help you create and manage virtual environments. Poetry integrates with virtual environments—see the [Poetry documentation](https://python-poetry.org/docs/managing-environments/).

The project uses [tox](https://tox.wiki/en/latest/) for running CI/CD pipelines. Create a development environment with `tox`:

```shell
tox devenv -e unit
source venv/bin/activate
```

### Testing

Using tox, you can run several operations:

```shell
tox run -e format                 # update your code according to linting rules
tox run -e lint                   # code style
tox run -e unit                   # unit tests
tox run -e integration-<domain>   # <domain> integration tests
```

Replace `<domain>` with one of `basic`, `bundle`, `sparkjob`, `kyuubi`, `object-storage` or `backup-restore`. To see all available environments, run `tox list`.

## Contributing to the documentation

The documentation is in the `docs/` folder of the [spark-k8s-bundle repository](https://github.com/canonical/spark-k8s-bundle) and is hosted on [Read the Docs](https://canonical.com/data/spark/docs/latest/).

### Propose a change

To edit the documentation content, we recommend the following process:

1. Create a branch, either in the main repository or in a fork, from the current `track/<major>.<minor>` branch, and modify the documentation files as necessary.
2. Open a pull request against the same `track/<major>.<minor>` branch to start the review. The pull request links to a preview build.
3. Once the pull request is approved and all comments are addressed, it can be merged. Read the Docs then builds the documentation from the branch and publishes it.

The [contributing guide](https://github.com/canonical/spark-k8s-bundle/blob/HEAD/CONTRIBUTING.md) explains what we expect from a pull request.

### Build and preview

You need `git`, `make` and Python 3 with the `venv` module. Clone the repository and go to the `docs/` folder:

```bash
git clone https://github.com/canonical/spark-k8s-bundle.git
cd spark-k8s-bundle/docs
```

To build the documentation and serve it locally, run:

```bash
make run
```

The first run creates a Python virtual environment in `docs/.venv` and installs the dependencies. When the build finishes, open `http://127.0.0.1:8000` in your browser. The preview rebuilds when you save a file.

To build the documentation once, without serving it, run `make html`.

### Check your changes

Run the checks before you open a pull request:

```bash
make spelling    # spelling
make woke        # inclusive language
make linkcheck   # links
make lint-md     # Markdown style
```

If the spelling check flags a correct word, such as a product name, add it to `docs/.custom_wordlist.txt`.

To see all available commands, run `make help`.

### Terminology

For product names, follow the conventions on the [Trademarks page](explanation-trademarks).

When documenting Kubernetes concepts, follow the [Kubernetes documentation style guide](https://kubernetes.io/docs/contribute/style/style-guide/#use-upper-camel-case-for-api-objects):

- Use UpperCamelCase for Kubernetes API objects, such as Pod, Service, Namespace, ConfigMap, Secret, Ingress, Deployment and Node. Use lowercase when discussing concepts or instances generally.
- Use `kubeconfig` for the configuration file and `KUBECONFIG` for the environment variable.
- Capitalize product names, such as Azure Kubernetes Service and Amazon Elastic Kubernetes Service.
