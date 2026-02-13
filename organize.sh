#!/bin/bash

# Set target directory (change this or pass as argument)
TARGET_DIR="${1:-$HOME/Downloads}"

cd "$TARGET_DIR" || exit

# Create folders
mkdir -p Images Documents Videos Music Archives Others

# Loop through files
for file in *; do
    # Skip directories
    [ -d "$file" ] && continue

    case "${file##*.}" in
        jpg|jpeg|png|gif|heic)
            mv "$file" Images/
            ;;
        pdf|doc|docx|txt|rtf)
            mv "$file" Documents/
            ;;
        mp4|mov|mkv)
            mv "$file" Videos/
            ;;
        mp3|wav|aac)
            mv "$file" Music/
            ;;
        zip|tar|gz|rar)
            mv "$file" Archives/
            ;;
        *)
            mv "$file" Others/
            ;;
    esac
done

echo "Files organized in $TARGET_DIR"

