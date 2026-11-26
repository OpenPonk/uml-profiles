# OpenPonk: UML Profiles

[![Nightly](https://github.com/OpenPonk/uml-profiles/actions/workflows/nightly.yml/badge.svg)](https://github.com/OpenPonk/uml-profiles/actions/workflows/nightly.yml) [![Coverage Status](https://coveralls.io/repos/github/OpenPonk/uml-profiles/badge.svg?branch=master)](https://coveralls.io/github/OpenPonk/uml-profiles?branch=master)

Core UML profile registration and stereotype application mechanism for [`uml-metamodel`](https://github.com/OpenPonk/uml-metamodel), along with minimal example/test profiles (`OpenPonk-ClockProfile`, `OpenPonk-IssuesProfile`).

## Installation

See [openponk.org/#direct-installation](https://openponk.org/#direct-installation) for the supported Pharo version.

```smalltalk
Metacello new
	baseline: 'OpenPonkUMLProfiles';
	repository: 'github://OpenPonk/uml-profiles';
	load.
```

## Documentation

Part of the [OpenPonk](https://openponk.org) platform. For architecture, the repository catalog, and contributing guidelines, see [`OpenPonk/.github`](https://github.com/OpenPonk/.github/blob/main/profile/README.md).
