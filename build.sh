#!/bin/bash
# Build Script - IPOR Protocol (Deduplicated)
# Refactored from Immunefi Instascope output

set -e

echo "Building IPOR Protocol contracts..."
forge build

echo "================================"
echo "Build complete"
echo "================================"
