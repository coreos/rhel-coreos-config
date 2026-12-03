#!/bin/bash
set -euo pipefail

# This script is used when running within the OpenShift CI clusters to fetch
# the RHEL and OCP yum repo files from an in-cluster service that mirrors the
# content.

urls=(
    "http://base-4-22-rhel910.ocp.svc.cluster.local"
    "http://base-4-22-rhel104.ocp.svc.cluster.local"
)

dest=$1; shift
variant=$1; shift

rm -f "$dest"
for url in "${urls[@]}"; do
    curl --fail -L "$url" >> "$dest"
done
