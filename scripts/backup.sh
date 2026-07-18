#!/bin/bash

# ===== 配置区 =====
SOURCE_DIR="/data/wiki"                    # Wiki.js 数据目录
BACKUP_DIR="/data/backup/wiki"             # 备份存放目录
DATE=$(date +%Y%m%d_%H%M%S)                # 时间戳
BACKUP_FILE="wiki_backup_${DATE}.tar.gz"   # 备份文件名
RETENTION_DAYS=30                          # 保留天数
LOG_FILE="/data/backup/wiki/backup.log"    # 日志文件

# ===== 执行备份 =====
echo "[$(date '+%Y-%m-%d %H:%M:%S')] 开始备份..." >> "$LOG_FILE"

tar -zcvf "${BACKUP_DIR}/${BACKUP_FILE}" -C / data/wiki >> "$LOG_FILE" 2>&1

if [ $? -eq 0 ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] 备份成功: ${BACKUP_FILE}" >> "$LOG_FILE"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] 备份失败!" >> "$LOG_FILE"
    exit 1
fi

# ===== 清理超期备份 =====
find "$BACKUP_DIR" -name "wiki_backup_*.tar.gz" -mtime +${RETENTION_DAYS} -exec rm -f {} \;
echo "[$(date '+%Y-%m-%d %H:%M:%S')] 已清理${RETENTION_DAYS}天前的旧备份" >> "$LOG_FILE"
echo "----------------------------------------" >> "$LOG_FILE"
