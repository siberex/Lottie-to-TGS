#!/bin/bash

# Directory containing the lottie files
input_dir="$PWD/assets"
# TGS output
output_dir="$PWD/tgs"

# Check if the directory exists
if [ ! -d "$input_dir" ]; then
    echo "Error: Directory '$input_dir' does not exist."
    exit 1
fi

# Process each JSON file in the directory
for file in "$input_dir"/*.json; do
    # Skip if no JSON files found
    [ -e "$file" ] || continue

    basename=$(basename "$file" .json)
    lottie_convert.py "$file" "${output_dir}/${basename}.tgs"
done

echo "Done."