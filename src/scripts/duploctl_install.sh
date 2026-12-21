#!/usr/bin/env bash

PARAM_VERSION=$(circleci env subst "${PARAM_VERSION}")

packagesNeeded=()

# check if python is installed
if ! command -v python &> /dev/null
then
    echo "Python could not be found"
    packagesNeeded+=("python3")
fi

# if pip is not installed
if ! command -v pip &> /dev/null
then
    echo "Pip could not be found"
    packagesNeeded+=("python3-pip")
fi

# if jq is not installed
if ! command -v jq &> /dev/null
then
    echo "jq could not be found"
    packagesNeeded+=("jq")
fi

if [ -x "$(command -v apk)" ];       then sudo apk add --no-cache "${packagesNeeded[*]}"
elif [ -x "$(command -v apt-get)" ]; then sudo apt update && sudo apt-get install "${packagesNeeded[*]}"
elif [ -x "$(command -v dnf)" ];     then sudo dnf install "${packagesNeeded[*]}"
elif [ -x "$(command -v zypper)" ];  then sudo zypper install "${packagesNeeded[*]}"
else echo "FAILED TO INSTALL PACKAGE: Package manager not found. You must manually install: ${packagesNeeded[*]}">&2; fi

# identify CircleCI to DuploCloud (X-Duplo-CI) for this and later steps
export DUPLO_CI=circleci
echo "export DUPLO_CI=circleci" >> "$BASH_ENV"

# Images may ship an old duploctl, so make sure the requested version is
# what runs: "latest" always upgrades, a pinned version installs on mismatch.
# pip show exits 1 when nothing is installed; tolerate it under -eo pipefail
INSTALLED_VERSION="$( { pip show duplocloud-client 2>/dev/null || true; } | awk '/^Version:/ {print $2}')"
if [[ "$PARAM_VERSION" == "latest" ]]; then
    pip install --upgrade duplocloud-client
    echo "duploctl is at the latest version"
elif [[ "$INSTALLED_VERSION" != "$PARAM_VERSION" ]]; then
    pip install "duplocloud-client==$PARAM_VERSION"
    echo "Installed duploctl $PARAM_VERSION (was: ${INSTALLED_VERSION:-none})"
fi

echo "Current Duplocloud versions:"
duploctl version -o yaml
