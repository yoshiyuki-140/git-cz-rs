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
├── adapter # handles interaction with the user
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
├── driver # executing git commands, and handling file system and other I/O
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

## About Test

Only unit tests are used in this project.
The `driver` and `adapter` crates interact with external system,
so they are tested manually.

## バージョンの更新手順

1. [Cargo.toml]の`[package]` > `version = "X.X.X"`を更新
2. 変更をコミット`git add . && git cz-rs`、プッシュ`git push`
4. タグの更新`git tag vX.X.X`
5. タグのプッシュ`git push --tags`
   
