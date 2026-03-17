#!/bin/bash

function folderNameHandler() {
    #assign local variable for directory name
    local DIRECTORY
    #assign local variable for counter of user input attempts
    local attempts=0
    #if cycle check invalid/valid initial argument and fall badck to interactive input if needed.
    if [ ! -d "$1" ]; then
        printf "Please, insert valid folder name or use Ctrl+C to cancel script execution: \n" >&2
        read DIRECTORY
        ((attempts++))
        # Trim whitespaces from user input
        DIRECTORY=$(echo "$DIRECTORY" | xargs)
            until [ -d "$DIRECTORY" ] || [ $attempts -ge 3 ]; do
                printf "Please, insert valid folder name or use Ctrl+C to cancel script execution: \n" >&2
                read DIRECTORY
                # handle 'enter' or empty user input
                if [ -z "$DIRECTORY" ]; then
                    ((attempts++))
                    continue
                else 
                    DIRECTORY=$(echo "$DIRECTORY" | xargs)
                    ((attempts++))
                fi
            done
        # if attempts exceeded - terminate the script
            if [ $attempts -ge 3 ]; then
                printf "You ran out of %s attempts. Script execution will be terminated." "$attempts" >&2
                return 1
            # output in case of successfully assigned variable from the user input
            elif [ -d "$DIRECTORY" ]; then
                printf "Logs from the %s folder will be archived." "$DIRECTORY" >&2
            fi 
        # Initial argument is valid and we will use it as the directory
    else
        DIRECTORY=$(echo "$1" | xargs)
        printf "Logs from the %s folder will be archived.\n" "$DIRECTORY" >&2
fi
echo "$DIRECTORY" 
}