#!/bin/bash

# Title: vfinder
# Description: Recursively searches a specified directory for common media files
# (videos) and either copies or moves them verbosely to a user-specified destination folder.

# --- Configuration ---
# Define common video file extensions (case-insensitive)
VIDEO_EXTENSIONS="mp4|mkv|avi|mov|wmv|flv|webm|ogg|mts|m4v"
# ---------------------

# 1. Argument Validation
# Now requires two (source, destination) or three (source, destination, -m flag) arguments.
if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
    echo "Usage: $0 <source_directory> <destination_directory> [ -m ]"
    echo ""
    echo "  -m : Move files instead of copying them (WARNING: original files are deleted)."
    echo ""
    echo "Example (Copy): $0 /path/to/my/archives ~/Desktop/new_video_dump"
    echo "Example (Move): $0 /path/to/my/archives /tmp/videos_moved -m"
    exit 1
fi

SOURCE_DIR="$1"
DEST_DIR="$2"
ACTION="copied"
COMMAND="cp -v" # Default command is copy

# 1.5 Process Move Flag
if [ "$#" -eq 3 ]; then
    FLAG="$3"
    if [ "$FLAG" == "-m" ] || [ "$FLAG" == "--move" ]; then
        ACTION="moved"
        COMMAND="mv -v"
        echo "--- WARNING: Move flag (-m) detected. Original files will be REMOVED. ---"
    else
        echo "Error: Unrecognized third argument '$FLAG'. Only '-m' or '--move' is supported, or omit for copy."
        exit 1
    fi
fi

# 2. Source Directory Validation
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist or is not a directory."
    exit 1
fi

# 3. Create Destination Directory
# The '-p' flag ensures the directory is created only if it doesn't exist,
# and it creates any necessary parent directories.
echo "Ensuring destination directory exists: $DEST_DIR"
mkdir -p "$DEST_DIR" || { echo "Fatal Error: Could not create destination directory '$DEST_DIR'. Check permissions or path."; exit 1; }

echo "--- Starting search and $ACTION operation ---"
echo "Searching recursively in: $SOURCE_DIR"
echo "Looking for extensions: $VIDEO_EXTENSIONS (case-insensitive)"
echo "Target destination: $DEST_DIR"
echo "---"

# 4. Search and Copy/Move Logic
# find: Start searching from SOURCE_DIR.
# -type f: Only match files (not directories).
# -iregex: Match files whose path ends with one of the defined extensions, ignoring case.
# -exec $COMMAND {} "$DEST_DIR" \;: For every matched file, execute the determined command (cp -v or mv -v).
find "$SOURCE_DIR" -type f -iregex ".*\.(${VIDEO_EXTENSIONS})$" -exec $COMMAND {} "$DEST_DIR" \;

echo "--- Operation complete ---"
echo "All found media files have been $ACTION to: $DEST_DIR"

