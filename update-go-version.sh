#!/usr/bin/env bash

config_file="$HOME/.sh_config"

# Get the currently installed version
current=$(go version | awk '{print $3}')   # e.g. go1.21.3
minor=$(echo "$current" | sed -E 's/^(go[0-9]+\.[0-9]+).*/\1/')  # e.g. go1.21

# Extract the latest matching minor version
latest_minor=$(curl -s --connect-timeout 5 "https://go.dev/dl/?mode=json" | \
  jq -r '.[].version' | \
  grep "^$minor" | \
  sort -V | tail -n1)

if [ -z "$latest_minor" ]; then
  echo "No matching minor version found."
  exit 1
fi

if [ "$current" = "$latest_minor" ]; then
  exit 0
fi

echo "⬆️  A newer go version is available: $latest_minor"

# Install versioned downloader wrapper (e.g., go1.22.5)
go install "golang.org/dl/${latest_minor}@latest"

if [ $? -ne 0 ]; then
  echo "download failed"
  exit 1
fi

# Download the SDK into $HOME/sdk/${latest_minor}
"${latest_minor}" download

# Update the GOROOT in the shell config file
if [[ -f "$config_file" ]]; then
  if grep -q '^export GOROOT=' "$config_file"; then
    sed -i.bak -E "s|^export GOROOT=.*|export GOROOT=\$HOME/sdk/${latest_minor}|" "$config_file"
    echo "✅ Updated to $latest_minor. run `source ~/.zshrc` to apply the changes"
  else
    echo "GOROOT not found in $config_file"
  fi
fi
