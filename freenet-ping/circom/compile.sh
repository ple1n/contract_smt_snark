#!/bin/bash

set -e

for file in *.circom; do
    if [[ -f "$file" ]]; then
        name="${file%.circom}"
        outdir="$name"
        mkdir -p "$outdir"
        echo "Compiling $file into $outdir..."
        circom --wasm --r1cs --prime vesta "$file" -o "$outdir"
    fi
done
