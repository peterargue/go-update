# go-update

Automatically keep your Go installation up-to-date with the latest patch versions.

## Overview

This tool checks if a newer patch version of Go is available for your currently installed minor version and updates it automatically. For example, if you have `go1.21.3` installed, it will check for and install newer `go1.21.x` versions, but won't jump to `go1.22.x`.

## Features

- Automatically detects your current Go version
- Checks for the latest patch release within the same minor version
- Downloads and installs updates using Go's official versioned downloader
- Updates your `GOROOT` environment variable in `~/.sh_config`
- Can be configured to run automatically on shell startup

## Prerequisites

- Go already installed
- `jq` for JSON parsing
- `curl` for fetching version information
- A `~/.sh_config` file with `GOROOT` exported (or modify the script for your shell config file)

## Installation

Run the install script to automatically add the update checker to your shell RC file:

```bash
./install.sh
```

This will append a few lines to your `~/.bashrc` or `~/.zshrc` that run the update check when you open a new terminal.

## Manual Usage

You can also run the update script manually:

```bash
./update-go-version.sh
```

## How It Works

1. Reads your current Go version (e.g., `go1.21.3`)
2. Extracts the minor version (e.g., `go1.21`)
3. Queries `https://go.dev/dl/?mode=json` for available versions
4. Finds the latest patch version matching your minor version
5. If a newer version exists:
   - Downloads the versioned installer using `go install golang.org/dl/...`
   - Downloads the SDK to `$HOME/sdk/`
   - Updates `GOROOT` in `~/.sh_config`

## Configuration

The script expects a configuration file at `$HOME/.sh_config` with a line like:

```bash
export GOROOT=$HOME/sdk/go1.21.5
```

If your shell configuration is in a different location, modify the `config_file` variable in `update-go-version.sh`.

## Notes

- The script only checks for patch updates within your current minor version
- It silently exits if you're already on the latest version
- Downloads are placed in `$HOME/sdk/`
- After an update, source your shell RC file to apply the new `GOROOT`: `source ~/.zshrc`
