#!/usr/bin/env bash
set -euo pipefail

# This script renders the C++ film using the cpp-3d-styles
# Style 04 code is already in film/

# Build the project
cmake -B build -S .
cmake --build build

# Run the renderer to generate the MP4
./build/renderer --output clips/film.mp4