#!/bin/bash
set -e

# Make sure to be in the right dir.
root=$(realpath "$0") || exit 1
root=$(dirname "$root") || exit 1
root=$(realpath "$root") || exit 1
cd "$root/lineage"

mkdir -p "out_gsi"
ln -sfnT "out_gsi" out # Yes, I know about OUT_DIR but it caused issues.
. build/envsetup.sh
lunch lineage_gsi_arm64-cp2a-userdebug
source "$root/build-filter-vendors.sh"
m
