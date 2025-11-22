#1 
# =======================================================
AUDIT_DIR="$HOME/exam_result/audit"
mkdir -p "$AUDIT_DIR"
cd "$AUDIT_DIR"
touch "notes.txt"
pwd > cwd.txt
echo "1. Environment preparation: Done."


#2
# =======================================================
cut -d: -f1 /etc/passwd > users.txt
grep "/bin/bash" /etc/passwd > bash_users.txt
sed 's|/bin/bash|/usr/bin/zsh|' /etc/passwd | head -n 5 > shell_preview.txt
echo "2. User analysis: Done."


#3
# =======================================================
uname > sysinfo.txt
arch >> sysinfo.txt
head -n 3 /etc/group > group_summary.txt
tail -n 2 /etc/group >> group_summary.txt
echo "3. System information collection: Done."


#4
#=======================================================
find /etc -type f -name "*.conf" > conf_files.txt
find /var/log -type f -printf "%s %p\n" 2>/dev/null | sort -nr | head -n 10 > top_logs.txt
echo "4. Discovery of files and logs: Done."


#5
# =======================================================
cp /etc/hosts hosts.bak
chmod 600 hosts.bak
ls -l hosts.bak > hosts_perm.txt
echo "5. Access management: Done."


#6
# =======================================================
find . -type f -name "*.txt" ! -name "hosts_perm.txt" ! -name "notes.txt" -delete
echo "6. Cleanup: Done."