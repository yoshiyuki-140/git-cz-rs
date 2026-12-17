# Abstract

This document provides the information for developers.

## Development Environment

This project uses [Development Containers](https://containers.dev/).
If you are unfamiliar with Dev Containers, please check out the [tutorial](https://code.visualstudio.com/docs/devcontainers/tutorial).

## Responsibility Of Each Crate

The `./crates` directory contains, library crates.
Each crate has its own responsibility.

```bash
$ tree crates/
crates/
├── adapter # data conversion between usecase and driver
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
├── driver # executing git commands, handling file system and other I/O (for example user interaction)
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
├── entity # Data types of commit message or `cz.json`
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
└── usecase # Builds prompt options and assembles the commit message.
    ├── Cargo.toml
    └── src
        └── lib.rs

9 directories, 8 files
```

And `main.rs` is Composition Root.

The following graph shows the direction of dependencies between components.

![Architecture Graph](./docs/images/architecture_graph.drawio.svg)

## About Test

Only unit tests are used in this project.
The `driver` and `adapter` crates interact with external system,
so they are tested manually.

## How to Release

1. Update the `version` field in the [package] section of [Cargo.toml](Cargo.toml).
1. Commit the change:
    ```bash
    git add . && git cz-rs
    ```
1. Push the commit:
    ```bash
    git push
    ```

1. Create a tag for the new version:
    ```bash
    git tag vX.X.X
    ```
1. Push the tag:
    ```bash
    git push origin vX.X.X`
    ```
   
