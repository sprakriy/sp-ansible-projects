#!/usr/bin/bash
. /home/dbadmin/scripts/couchbase.env
export NO_PROXY=169.254.169.254,.aws.wiley.com,127.0.0.1,localhost,10.223.34.75
MESSAGE_LOG="/home/dbadmin/scripts/query_logs/shutdown_`date +%Y%m%d%H%M`.log"
MESSAGE="Subject: Couchbase Shutdown on the node $i"
#HOT_CONTACTS="sprakriy@wiley.com,moschepkov@wiley.com,lbegelma@wiley.com,evorotilin@wiley.com,seshmako@wiley.com,tyukavkin@wiley.com"
HOT_CONTACTS="sprakriy@wiley.com"
ip=`hostname | cut -d "." -f1 | sed -e s'/ip-//; s/-/./g'`
sudo -u root -H bash
systemctl stop couchbase-server > $MESSAGE_LOG

mail -s "Couchbase Shutdown command issued before server $ip is shutdown " $HOT_CONTACTS <  $MESSAGE_LOG
