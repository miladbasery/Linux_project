# 🔍 Linux System Audit & Log Analyzer

A lightweight, automated Bash script designed to perform basic system auditing, user analysis, configuration discovery, and access management on Linux environments. 

The script executes sequentially across 6 distinct phases and outputs the results to a dedicated directory.

---

## 🛠️ Script Architecture & Phases

### 1. Environment Preparation
* **Action:** Creates a dedicated audit directory at `~/exam_result/audit` and navigates into it.
* **Outputs:** Generates an empty `notes.txt` and logs the current working directory path to `cwd.txt`.

### 2. User Analysis
* **Action:** 
  * Extracts all system usernames from `/etc/passwd`.
  * Filters and identifies users utilizing `/bin/bash` as their default shell.
  * Simulates a shell migration from `bash` to `zsh` for the first 5 entries.
* **Outputs:** `users.txt`, `bash_users.txt`, and `shell_preview.txt`.

### 3. System Information Collection
* **Action:** Captures core kernel/OS names and hardware architecture. It also samples the system groups by capturing the top 3 and bottom 2 lines of the group configuration file.
* **Outputs:** `sysinfo.txt` and `group_summary.txt`.

### 4. Discovery of Files & Logs
* **Action:** 
  * Scans the `/etc` directory for all configuration (`.conf`) files.
  * Finds, sorts, and lists the top 10 largest log files inside `/var/log` by size (suppressing permission errors).
* **Outputs:** `conf_files.txt` and `top_logs.txt`.

### 5. Access Management
* **Action:** Backs up the system's `hosts` file, restricts its permissions to read/write for the owner only (`chmod 600`), and logs the permission verification details.
* **Outputs:** `hosts.bak` and `hosts_perm.txt`.

### 6. Cleanup
* **Action:** Automatically purges temporary artifact files to keep the audit directory clean. It deletes all generated `.txt` files **except** for `notes.txt` and `hosts_perm.txt`.

---

## 📂 Final Directory Structure (Post-Cleanup)

After the script successfully concludes its execution, your output directory will look like this due to the step 6 cleanup process:

```text
~/exam_result/audit/
├── hosts.bak          # Backup of the system hosts file (Perms: 600)
├── hosts_perm.txt     # Log showing the updated permissions of hosts.bak
└── notes.txt          # Initial empty notes file
```
##🚀 How to Run
Follow these steps to execute the script on your Linux machine:

Save the script code into a file, for example, audit.sh.

Grant executable permissions to the script:
```
Bash
   chmod +x audit.sh
Run the script:
```
```
Bash
   ./audit.sh
```
⚠️ Note: Some operations (such as analyzing specific files in /etc or listing restricted logs in /var/log) may require root privileges. If you notice incomplete logs, run the script with sudo:
```
Bash
sudo ./audit.sh
```
