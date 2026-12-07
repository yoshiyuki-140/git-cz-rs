# Abstract

This document provides the information for developers.

## Development Environment

This project uses [Development Containers](https://containers.dev/).
If you are unfamiliar with Dev Containers, please check out the [tutorial](https://code.visualstudio.com/docs/devcontainers/tutorial).

## 動作確認方法

動作確認は簡単です。
開発者の環境にインストールしてしまえば良いです。

```bash
cd git-cz-rs # プロジェクトルートで実行すること
cargo install --path . # その時点でのソースコードでビルドしてインストール
```

## ファイルごとの責務

`./crates`ディレクトリ配下にライブラリクレートとして各層の責務が存在します。

```bash
$ tree crates/
crates/
├── adapter # ユーザとの対話
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
├── driver # gitコマンドの実行等, コンピュータとのI/O
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
├── entity # コミットメッセージの型や設定ファイル`cz.json`の型
│   ├── Cargo.toml
│   └── src
│       └── lib.rs
└── usecase # アプリケーションが行う文字列結合の処理
    ├── Cargo.toml
    └── src
        └── lib.rs

9 directories, 8 files
```

これらのクレートを呼び出し、全体の処理を統合するコードが`./src`配下の`main.rs`になります。

## テスト

テストコードは単体テストのみとし、定義した処理と同一ファイル内に書いています。
driver, adapterはユーザやコンピュータとのI/Oの処理であるため、単体テストではなく動作確認で十分としています。

## バージョンの更新手順

1. [Cargo.toml]の`[package]` > `version = "X.X.X"`を更新
2. 変更をコミット`git add . && git cz-rs`、プッシュ`git push`
4. タグの更新`git tag vX.X.X`
5. タグのプッシュ`git push --tags`
   
