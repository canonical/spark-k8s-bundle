# Contributing

## Overview

This document explains the processes and practices for contributing to this repository. We welcome contributions of all sizes, from typo fixes to new features.

If you would like to discuss use cases or a proposed implementation, reach out on the [Analytics Canonical Matrix public channel](https://matrix.to/#/#charmhub-analytics:ubuntu.com) or [Discourse](https://discourse.charmhub.io/).

To build, develop and test the Python package, see [python/DEVELOPING.md](python/DEVELOPING.md).

## Before you open a pull request

To make your pull request (PR) easier to review:

- For new features, architectural changes, or major documentation updates, [open an issue](https://github.com/canonical/spark-k8s-bundle/issues) first. Explain your problem with examples and your desired use case, so we can agree on the approach before you or we spend time on its implementation and review.
- Keep your PR focused and consistent with the structure of the codebase. If it contains unrelated changes, open a separate PR for each. Smaller PRs are easier to review and keep a clearer history on the default branch.
- Add or update the relevant documentation and tests in the same PR, or agree with the maintainers to add them later in a dedicated work item. In documentation, use product names as described on the [Trademarks](https://canonical.com/data/spark/docs/latest/explanation/trademarks/) page.
- In your PR description, say what was wrong or missing, why you chose your approach, and how you verified the result (for example, test output or a local docs build).
- Whether you write code or documentation by hand or with AI or other tools, test your changes locally and make sure you can explain how they work during review. PRs raised by contributors not willing to critically understand and discuss changes done by agents will be closed.

All changes require review before being merged. Code review typically examines code quality, test coverage, and the user experience for interacting with the other components of the Charmed Apache Spark solution.

We merge PRs with "Squash and merge", so all the commits in a PR become one commit on the target branch. Separate commits in one PR don't keep changes apart in the history; separate PRs do.

## Canonical Contributor Agreement

Before you contribute, read and sign the [Canonical contributor agreement](https://ubuntu.com/legal/contributors).