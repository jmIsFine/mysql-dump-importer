# Import Large MySQL Dump

This guide will help you import a large MySQL or MariaDB dump file into a local or remote database using a PowerShell script.

---

## 🧩 Prerequisites
- **MySQL/MariaDB** installed locally (e.g., via Laragon) or accessible remotely  
- **PowerShell** (Run as Administrator)  
- Your `.sql` dump file  

---

## 🚀 Steps

### 1. Create a Database
Create a new database in MySQL (e.g., using Laragon).  
Example database name:
```sql
deduplication_backup_10242025
```

---

### 2. Prepare Your Folder
Create a new folder to store the script and dump file.  
Example:
```
dedup_backup_10242025
```

Place the following files inside this folder:
- `import_large_mysql_dump.ps1`
- Your `.sql` dump file

---

### 3. Configure the Script
Open the file `import_large_mysql_dump.ps1` in a text editor and update the database connection details under the section:
```powershell
# ---- Configuration ----
```
Adjust the following values based on your setup:
- Database name  
- Username  
- Password  
- Host  
- Port  

---

### 4. Run PowerShell as Administrator
Open **PowerShell** with administrator privileges.

---

### 5. Navigate to the Folder
In PowerShell, navigate to the folder containing the script:
```powershell
cd "C:\Users\User\Downloads\dedup_backup_10242025"
```

---

### 6. Run the Script
Execute the PowerShell script with the following command:
```powershell
powershell -ExecutionPolicy Bypass -File .\import_large_mysql_dump.ps1
```

---

## ✅ Notes
- The script automatically handles large dump imports efficiently.  
- You can modify parameters in the script to optimize import performance.  
- Ensure that MySQL service is running before executing the script.  
