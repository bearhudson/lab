#!/bin/bash

# Title: vfinder
# Description: Recursively searches a specified directory for common media files
# (videos) and copies them verbosely to a designated folder.

# --- Configuration ---
# Define common video file extensions (case-insensitive)
VIDEO_EXTENSIONS="mp4|mkv|avi|mov|wmv|flv|webm|ogg|mts|m4v"

# Define the destination directory relative to the user's home folder
DEST_DIR="$HOME/Downloads/found_videos"
# ---------------------

# 1. Argument Validation
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <source_directory>"
    echo "Example: $0 /path/to/my/archives"
    exit 1
fi

SOURCE_DIR="$1"

# 2. Source Directory Validation
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist or is not a directory."
    exit 1
fi

# 3. Create Destination Directory
# The '-p' flag ensures the directory is created only if it doesn't exist,
# and it creates any necessary parent directories.
echo "Ensuring destination directory exists: $DEST_DIR"
mkdir -p "$DEST_DIR" || { echo "Fatal Error: Could not create destination directory."; exit 1; }

echo "--- Starting search and copy operation ---"
echo "Searching recursively in: $SOURCE_DIR"
echo "Looking for extensions: $VIDEO_EXTENSIONS (case-insensitive)"
echo "---"

# 4. Search and Copy Logic
# find: Start searching from SOURCE_DIR.
# -type f: Only match files (not directories).
# -iregex: Match files whose path ends with one of the defined extensions, ignoring case.
# -exec cp -v {} "$DEST_DIR" \;: For every matched file (represented by {}), execute the 'cp' command.
#   -v: verbose output (prints the file being copied, as requested).
#   \;: required terminator for -exec.
find "$SOURCE_DIR" -type f -iregex ".*\.(${VIDEO_EXTENSIONS})$" -exec cp -v {} "$DEST_DIR" \;

echo "--- Operation complete ---"
echo "All found media files have been copied to: $DEST_DIR"

