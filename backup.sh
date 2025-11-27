#!/bin/bash
# === konfigurasi ===
SOURCE_DIR="source_files"
BACKUP_DIR="backup"
LOG_FILE="logs/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="backup_$TIMESTAMP.tar.gz"

echo "=== backup dijalankan pada $TIMESTAMP ===" >> $LOG_FILE
# 1. cari file berdasarkan akstensi & tanggal modifikasi
FILES=$(find "$SOURCE_DIR" -name "*.txt" -o -name "*.pdf" -mtime -1)

if [ -z "$FILES" ]; then
echo "tidak ada file yang memenuhi kriteria." >> $LOG_FILE
echo "backup gagal: tidak ada file ditemukan."
exit 1

fi

#  2. kompres file
tar -czf "$BACKUP_DIR/$BACKUP_NAME" $FILES 2>> $LOG_FILE

# 3. cek apakah proses kompres berhasil
if [ $? -eq 0 ]; then
echo "backup berhasil: $BACKUP_NAME" >> $LOG_FILE
echo "backup berhasil!"
else
echo  "backup gagal saat proses kompres." >> $LOG_FILE
echo "backup gagal!"
exit 1
fi

