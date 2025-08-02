#!/bin/bash

# Directory containing the JSON files
input_dir="$PWD"
output_dir="$PWD"

# Check if the directory exists
if [ ! -d "$input_dir" ]; then
    echo "Error: Directory '$input_dir' does not exist."
    exit 1
fi

# Process each JSON file in the directory
for file in "$input_dir"/*.json; do
    # Skip if no JSON files found
    [ -e "$file" ] || continue

    # Extract the 'nm' value using jq
    new_name=$(jq -r '.nm' "$file")

    # Check if we got a valid name
    if [ -z "$new_name" ]; then
        echo "Warning: Could not extract 'nm' from $file or it's empty. Skipping."
        continue
    fi

    # Get current filename without path and extension
    current_basename=$(basename "$file" .json)

    # Skip if filename already matches nm property
    if [ "$current_basename" = "$new_name" ]; then
        continue
    fi

    # Construct new path
    new_path="$output_dir/$new_name.json"
    # Rename the file
    mv -- "$file" "$new_path"
done

echo "Done."