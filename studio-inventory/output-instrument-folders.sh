#!/bin/bash

SOURCE_DIR="/Volumes/Music/Instruments"
OUTPUT_DIR="/Users/Scott/Documents/ChatGPT/NIN Track Construction Tutorials/studio-inventory/instrument-folders"

# Format: Subdirectory | Max Depth | Output File Name

folders=(
    "10 Phantom Rooms|1|10-phantom-rooms"
    "Bogren Digital|1|bogren-digital"
    "Cinematic Studios|1|cinematic-studios"
    "East West|1|east-west"
    "Frozen Plain|1|frozen-plain"
    "Heavyocity|1|heavyocity"
    "Keepforest|1|keepforest"
    "Klang|1|klang"
    "Klang|1|klang"
    "Native Instruments/Battery Expansions|1|ni-instruments-battery-expansions"
    "Native Instruments/Expansions|1|ni-expansions"
    "Native Instruments/Leap Expansions|1|ni-leap-expansions"
    "Native Instruments/Maschine|1|ni-maschine"
    "Native Instruments/Massive|1|ni-massive"
    "Native Instruments/Massive X|1|ni-massive-x"
    "Native Instruments/Massive XL|1|ni-massive-xl"
    "Native Instruments/Reaktor|1|ni-reaktor"
    "Native Instruments/Instruments|1|ni-instruments"
    "Orchestral Tools|1|orchestral-tools"
    "Toybox|1|toybox"
    "XLN Audio|1|xln-audio"
    "ZeroG|1|zero-g"
)

# Ensure the output directory exists
mkdir -p "$OUTPUT_DIR"

# Process each folder
for folder in "${folders[@]}"; do

    IFS='|' read -r subfolder max_depth output_name <<< "$folder"

    source_dir="${SOURCE_DIR}/${subfolder}"
    output_file="${OUTPUT_DIR}/${output_name}-folders.txt"

    echo "Processing: $source_dir"

    if [[ -d "$source_dir" ]]; then

        find "$source_dir" \
            -type d \
            -mindepth 1 \
            -maxdepth "$max_depth" \
            -exec basename {} \; \
            | sort > "$output_file"

        echo "  Saved: $output_file"

    else
        echo "  ERROR: Directory does not exist"
    fi

done

echo "Finished."