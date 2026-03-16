#!/bin/bash

#absolute directory path
BASE_DIR=$(dirname "$(realpath "$0")")
#module imported
source "$BASE_DIR/modules/folder_name_handler.sh"

# processing 1st user input: folder that needs to be archived
VALID_IN_DIR=$(folderNameHandler "$1")

mkdir -p "$HOME"/archived_logs
OUT_DIR="$HOME/archived_logs"

tar -czvf "$OUT_DIR"/logs_archive-$(date +%Y-%m-%d-%H-%M).tar.gz "$VALID_IN_DIR"