## Project url
Built according to the requirements of https://roadmap.sh/projects/log-archive-tool

## Log Archive Tool
Tool to archive logs on a set schedule by compressing them and storing them in a new directory, this is especially useful for removing old logs and keeping the system clean while maintaining the logs in a compressed format for future reference.

## Features and capabilities
- Processes path to logs folder that needs to be archived as a script argument or manual user input (if argument not passed)
- Validates the path
- Creates *.tar.gz archive
- Saves archived logs in ~/archived_logs folder
- Stores event history in ~/archived_logs/archive_history.log file

## Installation and usage
1. Clone repo to your machine (one of the options to use: git clone https://github.com/Ilgarzxc/02_Log_Archive_Tool)
2. Since we have multiple files in ./modules folder and all these files along with our system_stats.sh need to be executable, we need to start from a single-line command (should be executed from downloaded repo folder) find . -type f -name "*.sh" -exec chmod +x {} \; this command will make all .sh files in the designated folder executable for all users on this machine.
3. Run the script: If you're currently in the repo directory (can be checked with pwd), then run it with ./logs_archive_tool.sh $1 (where $1 is the path to folder with logs which needs to be archived).

# I/O example
=====================ARCHIVE CREATION==========================
[ilgar@IlgArch 02_Log_Archive_Tool]$ ./log_archive_tool.sh pipa
Please, insert valid folder name or use Ctrl+C to cancel script execution: 
/home/ilgar/sysadmin_tool/logs
Logs from the /home/ilgar/sysadmin_tool/logs folder will be archived.tar: Removing leading `/' from member names
/home/ilgar/sysadmin_tool/logs/
/home/ilgar/sysadmin_tool/logs/sysadmin.log
Archived /home/ilgar/sysadmin_tool/logs → logs_archive-2026-03-17 19:23:37.tar.gz at 2026-03-17 19:23:37
=======================LOGFILE=================================
[ilgar@IlgArch 02_Log_Archive_Tool]$ cat ~/archived_logs/
archive_history.log
logs_archive-2026-03-17-00-57/
logs_archive-2026-03-17-00-57.tar.gz
logs_archive-2026-03-17-01-02.tar.gz
logs_archive-2026-03-17 19:23:37.tar.gz
[ilgar@IlgArch 02_Log_Archive_Tool]$ cat ~/archived_logs/archive_history.log 
Archived /home/ilgar/sysadmin_tool/logs → logs_archive-2026-03-17 19:23:37.tar.gz at 2026-03-17 19:23:37
=======================EMAIL NOTIFICATION======================
[ilgar@IlgArch 02_Log_Archive_Tool]$ ./log_archive_tool.sh pipa home/ilgar/sysadmin_tool/logs
Please, insert valid folder name or use Ctrl+C to cancel script execution: 
/home/ilgar/sysadmin_tool/logs
Logs from the /home/ilgar/sysadmin_tool/logs folder will be archived.tar: Removing leading `/' from member names
/home/ilgar/sysadmin_tool/logs/
/home/ilgar/sysadmin_tool/logs/sysadmin.log
Archived /home/ilgar/sysadmin_tool/logs → logs_archive-2026-03-17 19:41:51.tar.gz at 2026-03-17 19:41:51
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100     97   0      0   0     97      0     98                              0


## Additional options
To enable notifications to your personal email, replase the values below with your login and recipient email:
    --mail-from "your@gmail.com" \
    --mail-rcpt "target@gmail.com" \
    --user "your@gmail.com:$APP_PASSWORD" \

### Never commit your .env file or your App Password to GitHub.

Additionally, you need to save APP_PASSWORD as .env variables (.env file already imported into the main script). Please, follow this google documentation to create one: https://support.google.com/mail/answer/185833?hl=en 
