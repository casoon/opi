---
title: Installation
description: Install the release binary with the installer, or build it from crates.io.
order: 1
---

## Installer

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/casoon/opi/releases/latest/download/opi-installer.sh | sh
```

Every release ships this installer. It downloads the archive for your platform, checks it
against the published SHA-256 and puts `opi` in `~/.local/bin` (or `$XDG_BIN_HOME`). If that
directory is not on your `PATH`, it adds it to your shell configuration.

This exists because `cargo install opi` builds the binary on your machine, and needing a Rust
toolchain is a poor requirement for a tool whose point is that you can use it in any
repository. The binaries come out of CI.

| Variable | Purpose |
| --- | --- |
| `OPI_UNMANAGED_INSTALL` | Install into this directory instead, without touching `PATH` |
| `OPI_NO_MODIFY_PATH` | Set to `1` to leave the shell configuration alone |

To install a specific version, replace `latest/download` with `download/vX.Y.Z` in the URL.
The older `install.sh` link still works and hands over to this installer; it still reads
`OPI_VERSION` and `OPI_INSTALL_DIR`.

| Archive | Platform |
| --- | --- |
| `opi-aarch64-apple-darwin.tar.gz` | macOS, Apple silicon |
| `opi-x86_64-apple-darwin.tar.gz` | macOS, Intel |
| `opi-aarch64-unknown-linux-musl.tar.gz` | Linux, arm64 |
| `opi-x86_64-unknown-linux-musl.tar.gz` | Linux, x86-64 |

The Linux binaries are static musl builds, so the distribution does not matter. Each archive
holds a folder `opi-<target>/` with the binary, README, LICENSE and CHANGELOG; to install one
by hand, unpack it and move `opi-<target>/opi` onto your `PATH`.

## Verify a download

Official binaries come only from the
[GitHub releases of `casoon/opi`](https://github.com/casoon/opi/releases), built there by the
release workflow. Check the hash and the signed build provenance:

```sh
shasum -a 256 -c opi-<target>.tar.gz.sha256
gh attestation verify opi-<target>.tar.gz --repo casoon/opi
```

Each release also carries a CycloneDX SBOM, `opi.cdx.xml`, with the same signed build
provenance (`gh attestation verify opi.cdx.xml --repo casoon/opi`). The binaries are built
with `cargo auditable`, so the dependency list sits inside them:

```sh
cargo audit bin opi
```

## With cargo-binstall

```sh
cargo binstall opi
```

[cargo-binstall](https://github.com/cargo-bins/cargo-binstall) finds the same release binary
on GitHub and puts it in `~/.cargo/bin`, without building anything. It checks neither the
published SHA-256 nor the attestation (its signature support is minisign only) — the installer
checks the hash. To verify a binstall install, download the archive of the same version
and target, verify it as above, and compare the binary inside it with the installed one:

```sh
tar -xzOf opi-<target>.tar.gz opi-<target>/opi | shasum -a 256
shasum -a 256 ~/.cargo/bin/opi
```

## From crates.io

```sh
cargo install opi
```

This builds `opi` locally. It needs Rust `1.88` or newer.

## Shell completions

`opi --completions <shell>` prints a script that completes flags, workflow names and the
script names of the project you are standing in.

```sh
# bash: add to ~/.bashrc
source <(opi --completions bash)

# zsh: put it on the fpath before compinit (e.g. in ~/.zshrc)
opi --completions zsh > "${fpath[1]}/_opi"

# fish
opi --completions fish > ~/.config/fish/completions/opi.fish
```

## Unix only

`opi` runs a script by replacing its own process with `exec`, so `Ctrl-C` reaches the dev
server rather than killing a wrapper, and its interactive list drives termios directly.
Windows offers neither. Building on Windows fails with an explicit message rather than
producing a degraded binary — see [Constraints](../../constraints/).

## Another `opi`

`opi` is unrelated to [OdradekAI/opi](https://github.com/OdradekAI/opi), which owns the
`opi-*` crate namespace on crates.io. Installing both puts two `opi` binaries in
`~/.cargo/bin`.

## Check it

```sh
opi --version
```
