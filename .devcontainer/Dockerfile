FROM mcr.microsoft.com/devcontainers/rust:2-1-trixie

RUN apt-get update \
    && apt-get -y install --no-install-recommends vim

# Install git-cz-rs
RUN curl --proto '=https' --tlsv1.2 -LsSf https://github.com/yoshiyuki-140/git-cz-rs/releases/download/v1.1.1/git-cz-rs-installer.sh | sh