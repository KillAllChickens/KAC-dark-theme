#!/bin/bash

# AI generated script

if ! command -v jq &> /dev/null; then
    echo "Error: 'jq' is not installed. Please install it to use this script."
    echo "e.g., 'sudo apt-get install jq' or 'brew install jq'"
    exit 1
fi


if [ ! -f "manifest.json" ]; then
    echo "Error: manifest.json not found in the current directory."
    exit 1
fi


echo "Reading details from manifest.json..."

name=$(jq -r '.name' manifest.json | tr '[:upper:]' '[:lower:]' | tr ' ' '_')
version=$(jq -r '.version' manifest.json)

if [ -z "$name" ] || [ -z "$version" ]; then
    echo "Error: Could not read name or version from manifest.json."
    exit 1
fi

echo "  > Theme Name: $name"
echo "  > Version: $version"


FILENAME="${name}-v${version}.zip"


if [ -f "$FILENAME" ]; then
    echo "Removing old archive: $FILENAME"
    rm "$FILENAME"
fi


echo "Creating new archive: $FILENAME"

zip -r "$FILENAME" manifest.json images -x ".*" -x "__MACOSX"

echo "------------------------------------------"
echo "✅ Success! Theme packaged as $FILENAME"
echo "------------------------------------------"