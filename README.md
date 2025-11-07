# Simple Backup Tool

This is a simple Bash script that creates backups of any folder.  
The script compresses the folder into a `.tar.gz` file, creates a checksum to verify the backup, and skips unnecessary files like `.git`, `node_modules`, and `.cache`.

---

## ✅ How the Script Works

### 1. You choose a folder to back up  
Example:
./backup.sh /path/to/my_folder

shell
Copy code

### 2. The script creates a compressed backup  
Example name:
backup-2024-11-03-1430.tar.gz

yaml
Copy code
This means:
- Date: 2024-11-03  
- Time: 14:30 (2:30 PM)

### 3. The script creates a checksum file  
Example:
backup-2024-11-03-1430.tar.gz.sha256

yaml
Copy code
This “fingerprint” verifies the backup is not corrupted.

### 4. The script automatically skips these folders:
- `.git`
- `node_modules`
- `.cache`

You can also add your own skip patterns.

---

## ✅ Usage

Run the script like this:

./backup.sh /folder/you/want/to/backup

vbnet
Copy code

Optional: choose where backups go

./backup.sh /my/folder --out /my/backups

makefile
Copy code

Optional: use MD5 instead of SHA256

./backup.sh /my/folder --algo md5

makefile
Copy code

Optional: extra excludes

./backup.sh /my/folder --exclude-file backup_excludes.txt

yaml
Copy code

---

## ✅ Example Output

After running the script:

📦 Creating archive: backups/backup-2024-11-03-1430.tar.gz
🔐 Creating checksum: backups/backup-2024-11-03-1430.tar.gz.sha256
✅ Backup OK!

yaml
Copy code

Files created:
backup-2024-11-03-1430.tar.gz
backup-2024-11-03-1430.tar.gz.sha256

yaml
Copy code

---

## ✅ Requirements

- Linux or WSL (Ubuntu)
- `bash`
- `tar`
- `sha256sum` or `md5sum`

---

## ✅ Summary

This project provides a simple and reliable way to:
- Create compressed backups  
- Verify backup integrity with checksums  
- Skip unnecessary files  
- Control output location  
- Customize excludes  

Easy to use and easy to modify!