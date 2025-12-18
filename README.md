# AWS S3 Backup Automation (Bash + SES + Cron)

## 📌 Overview
This project is a real-world **AWS automation solution** that creates compressed backups of local data, uploads them to **Amazon S3**, and sends **email notifications using Amazon SES**.  
The entire process is fully automated using **Linux cron jobs**.

---

## 🛠️ Technologies Used
- Bash scripting
- Amazon S3
- Amazon SES
- AWS IAM (EC2 Role)
- Linux (Ubuntu)
- Cron jobs

---

## ⚙️ How It Works
1. Compresses a specified directory into a timestamped `.tar.gz` file
2. Uploads the backup to an S3 bucket
3. Logs all actions and errors
4. Sends an email notification upon successful upload
5. Runs automatically on a schedule using cron

---

## 📂 Project Structure
```text
.
├── my-backup3.sh
├── README.md
└── logs.log


AWS Requirements

An EC2 instance with an IAM Role that allows:

s3:PutObject

ses:SendEmail

An existing S3 bucket

Amazon SES configured and verified (sandbox or production)

AWS CLI installed on the EC2 instance




Cron Configuration

Example system cron entry (/etc/crontab):
*/2 * * * * root /home/ubuntu/scripts/my-backup3.sh >> /home/ubuntu/backup/cron.log 2>&1



Email Notification

Emails are sent using Amazon SES after a successful backup upload.




What I Learned

Writing production-ready Bash scripts

Debugging cron environment issues

Using IAM roles securely with EC2

Integrating multiple AWS services

Automating backups reliably




Future Improvements

Email alerts on failure

Attach log file to email

Least-privilege IAM policy

Backup retention and cleanup

CloudWatch monitoring




📸 Screenshots

Screenshots demonstrating:

Script execution

S3 upload

SES email confirmation

Cron job configuration



👤 Author

Mary Andraous
Aspiring Cloud / DevOps Engineer
