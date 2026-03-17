#!/bin/bash

# determine script directory and load folder validation module
BASE_DIR=$(dirname "$(realpath "$0")")
source "$BASE_DIR/modules/folder_name_handler.sh"
source "$BASE_DIR/.env"

# processing 1st user input: folder that needs to be archived. Validation included.
if ! VALID_IN_DIR=$(folderNameHandler "$1"); then
    echo "Error: invalid directory" >&2
    exit 1
fi

# create storage directory for archives and assign its path to variable
mkdir -p "$HOME"/archived_logs
OUT_DIR="$HOME/archived_logs"

# archive path and name is concatenated variables out_dir and archive_name
ARCHIVE_NAME="logs_archive-$(date '+%Y-%m-%d %H:%M:%S').tar.gz"
tar -czvf "$OUT_DIR"/"$ARCHIVE_NAME" "$VALID_IN_DIR"

# add extra line to logfile to save the event with the timestamp, filename, etc.
LOG_LINE="Archived $VALID_IN_DIR → $ARCHIVE_NAME at $(date '+%Y-%m-%d %H:%M:%S')"
echo "$LOG_LINE" | tee -a "$OUT_DIR/archive_history.log"

#gmail notifications
curl --url "smtps://smtp.gmail.com:465" \
    --ssl-reqd \
    --mail-from "your@gmail.com" \
    --mail-rcpt "target@gmail.com" \
    --user "your@gmail.com:$APP_PASSWORD" \
    -T <(echo -e "Subject: Log archive notification\n\nArchive created: $ARCHIVE_NAME")