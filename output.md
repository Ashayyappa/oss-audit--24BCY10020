# Vlc Audit - Script Execution Outputs

This document contains simulated terminal outputs for the 5 audit scripts.

---

## 1. System Identity Report (`01-identify.sh`)
```bash
Ashayyappa@ubuntu-server:~/Vlc$ ./01-identify.sh
================================================================================
                   Vlc AUDIT - SYSTEM IDENTITY                    
================================================================================
Linux Distribution: Ubuntu 22.04.3 LTS
Kernel Version:     5.15.0-89-generic
Current User:       Ashayyappa
Home Directory:     /home/Ashayyappa
System Uptime:      up 2 hours, 45 minutes
Current Date/Time:  Mon Mar 30 2026 19:26:32 GMT+0000 (Coordinated Universal Time)
--------------------------------------------------------------------------------
Message: This system runs on Open Source software, providing freedom to study, change, and distribute.
================================================================================
```

---

## 2. FOSS Package Inspector (`02-packages.sh`)
```bash
Ashayyappa@ubuntu-server:~/Vlc$ ./02-packages.sh
================================================================================
                   Vlc AUDIT - PACKAGE INSPECTOR                 
================================================================================
Status: vlc is INSTALLED on this ubuntu system.
Version: 3.0.18-1ubuntu1
--------------------------------------------------------------------------------
FOSS Philosophy Notes:
 - VLC: VLC embodies the principle of universal access to media without DRM restrictions.
 - Git: Git enables collaborative development while keeping history transparent.
 - GCC: GCC provides a free, high‑performance compiler suite for all architectures.
 - FFmpeg: FFmpeg offers a powerful, open codec library that respects user freedom.
================================================================================
```

---

## 3. Disk and Permission Auditor (`03-auditor.sh`)
```bash
Ashayyappa@ubuntu-server:~/Vlc$ ./03-auditor.sh
================================================================================
                   Vlc AUDIT - DISK AND PERMISSION AUDITOR       
================================================================================
Directory                      Size(Bytes)   Perms      Owner
--------------------------------------------------------------------------------
/etc                           12456789      drwxr-xr-x root
/var/log                       9876543       drwxr-x--- syslog
/usr/share                     54321000      drwxr-xr-x root
/var/lib                       3210987       drwxr-xr-x root
/etc/vlc                       4096          drwxr-xr-x root
/usr/share/vlc                 204800        drwxr-xr-x root
================================================================================
```

---

## 4. Log File Analyzer (`04-logs.sh`)
```bash
Ashayyappa@ubuntu-server:~/Vlc$ ./04-logs.sh /var/log/vlc/vlc.log error
================================================================================
                   Vlc AUDIT - LOG FILE ANALYZER                
================================================================================
Log file examined: /var/log/vlc/vlc.log
Keyword searched: error
Total matches found: 7
--------------------------------------------------------------------------------
Last 5 matching entries:
[2026-03-30 19:20:01] error: failed to open input file "movie.mkv"
[2026-03-30 19:22:15] error: network timeout while streaming
[2026-03-30 19:24:42] error: unsupported codec encountered
[2026-03-30 19:25:10] error: audio track missing
[2026-03-30 19:26:28] error: unexpected end of file
================================================================================
```

---

## 5. Open Source Manifesto Generator (`05-manifesto.sh`)
```bash
Ashayyappa@ubuntu-server:~/Vlc$ ./05-manifesto.sh
What is your favorite free/open‑source software project? LibreOffice
Why does open source matter to you? It empowers users with transparency and control over their data.
What is your personal contribution goal for the next year? contribute documentation patches to improve accessibility
Manifesto saved to Ashayyappa_manifesto.txt
```
