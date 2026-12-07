#!/bin/bash

# if an error occured, then stop handling.
set -e

# for `ll` alias
sed -i 's/^#alias ll=/alias ll=/' ~/.bashrc
# for `la` alias
sed -i 's/^#alias la=/alias la=/' ~/.bashrc
# for `l` alias
sed -i 's/^#alias l=/alias l=/' ~/.bashrc

# install cargo-llvm-cov
cargo install cargo-llvm-cov

# insert a line breaker in front of the prompt `$`
sed -i 's/\${removecolor}\\\$ /\${removecolor}\\n\\\$ /' ~/.bashrc