#!/bin/bash

set -eo pipefail

VERSION=${1:-}
if [[ -z "$VERSION" ]]; then
    echo "ERROR: Missing version argument."
    echo "Usage: $0 <version>"
    exit 1
fi

if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "ERROR: Invalid version format. Expected X.Y.Z"
    exit 1
fi

connect-iq-sdk-manager agreement accept
connect-iq-sdk-manager login
connect-iq-sdk-manager sdk set "$VERSION"
export CONNECT_IQ_PATH=`connect-iq-sdk-manager sdk current-path`
cp -a $CONNECT_IQ_PATH /connectiq
connect-iq-sdk-manager device download --download-all
