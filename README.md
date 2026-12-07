# git-cz-rs

This is a very simple Commitizen tool.

## Install

Please see the [latest release](https://github.com/yoshiyuki-140/git-cz-rs/releases/latest) for how to install.

## Usage

When you have installed git-cz-rs,
you can just type the following command.

```bash
git cz-rs
```

<img width="2500" height="1000" alt="feature-3" src="https://github.com/user-attachments/assets/598767a1-f79c-44f9-bbe4-ecaada8b9496" />

## Option

`cz.json` is the configuration file for git-cz-rs.
git-cz-rs searches for `cz.json` starting from the current directory and moving up through each parent directory, and uses the first one it finds.
If no `cz.json` is found, git-cz-rs falls back to `~/cz.json`.
If neither exists, git-cz-rs uses the default settings.
