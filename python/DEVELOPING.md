# Developing spark-k8s-test

`spark-k8s-test` is the Python package in this folder. It provides utilities and fixtures for writing Charmed Apache Spark tests.

To build and develop the package, we recommend using [Poetry](https://python-poetry.org/). For installing Poetry on different platforms, see the [Poetry installation guide](https://python-poetry.org/docs/#installation).

## Install from source

To install the package with poetry, checkout the repository

```bash
git clone https://github.com/canonical/spark-k8s-bundle.git
cd spark-k8s-bundle/python
```

and run

```bash
poetry install
```

## Set up a development environment

When developing we advise you to use virtual environment to confine the installation of this package and its dependencies. Please refer to [venv](https://docs.python.org/3/library/venv.html), [pyenv](https://github.com/pyenv/pyenv) or [conda](https://docs.conda.io/en/latest/), for some tools that help you to create and manage virtual environments. We also advise you to read how Poetry integrates with virtual environments [here](https://python-poetry.org/docs/managing-environments/).

The project uses [tox](https://tox.wiki/en/latest/) for running CI/CD pipelines.

You can create an environment for development with `tox`:

```shell
tox devenv -e unit
source venv/bin/activate
```

## Testing

Using tox you can also run several operations, such as

```shell
tox run -e format                 # update your code according to linting rules
tox run -e lint                   # code style
tox run -e unit                   # unit tests
tox run -e integration-<domain>   # <domain> integration tests
```

Replace `<domain>` with one of `basic`, `bundle`, `sparkjob`, `kyuubi`, `object-storage` or `backup-restore`. To see all available environments, run `tox list`.
