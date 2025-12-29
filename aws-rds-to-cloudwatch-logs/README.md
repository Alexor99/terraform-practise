# CloudWatch Logs Insights Queries for RDS PostgreSQL

This repository contains a set of CloudWatch Logs Insights queries for auditing and analyzing PostgreSQL logs on Amazon RDS. These queries help track user activity, DDL statements, errors, and general database events.

---

## CloudWatch Logs Insights Queries

```sql
-- 1. All User Logins
fields @timestamp, @message
| filter @message like /connection authorized/
| filter @message not like /user=rdsadmin/
| parse @message "LOG:  connection authorized: user=* database=* application_name=*" 
      as log_user, log_db, app_name
| sort @timestamp desc

Description: Shows all user connections to the database, excluding the system user rdsadmin. Displays timestamp, user, database, and application name.

-- 2. All Disconnections
fields @timestamp, @message
| filter @message like /disconnection/
| parse @message "LOG:  disconnection: session time:* user=* database=* host=* port=*" 
      as session_time, log_user, log_db, log_host, log_port
| sort @timestamp desc

Description: Displays all session disconnections with session duration, user, database, client IP, and port.

-- 3. All DDL Statements
fields @timestamp, @message
| filter @message like /statement:/
| filter @message like /(CREATE|ALTER|DROP|TRUNCATE|RENAME) /
| parse @message "statement:*" as ddl_statement
| sort @timestamp desc

Description: Shows all DDL statements (CREATE, ALTER, DROP, TRUNCATE, RENAME). Useful for auditing schema changes.

-- 4. All ERROR-Level Logs
fields @timestamp, @message
| filter @message like /ERROR/
| sort @timestamp desc

Description: Displays all logs with ERROR level, useful for monitoring failures and exceptions.

-- 5. All Logs (Recent)
fields @timestamp, @log
| sort @timestamp desc
| limit 10000

Description: Displays the most recent logs (up to 10,000) for general inspection and troubleshooting.