#!/bin/bash
#
#variables
aws="/usr/local/bin/aws"
time=$(date +%Y-%m-%d_%H-%M-%S)
requested_file="/home/ubuntu/my-data"
dest="/home/ubuntu/backup"
backup_file=my_data_$time.tar.gz
LOG="/home/ubuntu/backup/logs.log"
s3_buk="s3-bash-backup154"
to_upload="$dest/$backup_file"

if  [ ! -x "$aws" ]
then
        echo "aws CLI need to be installed first"
        exit 1
fi


tar -czvf "$dest/$backup_file" "$requested_file"
if [ $? -eq 0 ]
then
        echo " compression completed successfully" | tee -a "$LOG"
	echo
else
        echo "compression failed" | tee -a "$LOG"
fi


$aws s3 cp "$to_upload" "s3://$s3_buk"
if [ $? -eq 0 ]
then
        echo "back up sucseesfully uploaded to s3 bucket :$s3_buk" | tee -a "$LOG"
	echo
else
        echo " uploading to s3 bucket : "$s3_buk" has failed" | tee -a "$LOG"
fi


$aws ses send-email \
--from "mary.george.gd@gmail.com" \
--to "maryandraous108@gmail.com" \
--subject "Backup Success: $backup_file" \
--text "Backup $backup_file was uploaded successfully to S3 bucket $s3_buk at $(date)"
if [ $? -eq 0 ]
then
        echo "confirmation email has been sent"
fi
