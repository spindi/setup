# Raise macOS's limits on open files and processes, for tools that open many files at once
# (file watchers, big test runs, language servers) and fail with "too many open files".
#   sysctl.conf   kern.maxfiles: open files allowed across the whole system
#   launchd.conf  maxfiles / maxproc: soft and hard limits for launchd and the apps it starts
#                 (macOS has ignored this file since 10.10 Yosemite, so this line does nothing now)
#   profile       ulimit -n: the open-file limit for each new login shell
# Appends to the files each time it runs, so run it once per Mac with bash, then restart.
# Needs sudo.

echo 'kern.maxfiles=20480' | sudo tee -a /etc/sysctl.conf
echo -e 'limit maxfiles 8192 20480\nlimit maxproc 1000 2000' | sudo tee -a /etc/launchd.conf
echo 'ulimit -n 4096' | sudo tee -a /etc/profile
