#!/usr/bin/bash
. /home/dbadmin/scripts/couchbase.env
export NO_PROXY=169.254.169.254,.aws.wiley.com,127.0.0.1,localhost,10.223.182.147
MESSAGE_LOG="/home/dbadmin/scripts/query_logs/rebalance_`date +%Y%m%d%H%M`.log"
MESSAGE="Subject: Failed over the node $i"
#HOT_CONTACTS="sprakriy@wiley.com,moschepkov@wiley.com,lbegelma@wiley.com,evorotilin@wiley.com,seshmako@wiley.com,tyukavkin@wiley.com"
HOT_CONTACTS="sprakriy@wiley.com"
ip=`hostname | cut -d "." -f1 | sed -e s'/ip-//; s/-/./g'`
echo "the ip address is $ip"

echo "Rebalancing now"
couchbase-cli rebalance -c 10.221.238.100:8091 \
--username admin \
--password admin1  > $MESSAGE_LOG

#echo "Sleeping for 15 seconds after failover command issued"
# The following line is commented because we wont get the prompt until rebalance is done
#sleep 15

#mail -s "Rebalance command issued after failover " $HOT_CONTACTS <  $MESSAGE_LOG
#
couchbase-cli server-add -c 10.221.238.100 \
--username admin \
--password admin1 \
--server-add  http://$ip:8091 \
--server-add-username admin \
--server-add-password admin1 \
--services query >> $MESSAGE_LOG

#mail -s "Add Server command is issued " $HOT_CONTACTS <  $MESSAGE_LOG

#echo "Sleeping for 15 seconds after add command issued"
#sleep 15

couchbase-cli recovery -c 10.221.34.121:8091 \
--username admin \
--password admin1 \
--server-recovery $ip:8091 \
--recovery-type full >> $MESSAGE_LOG


echo "Rebalancing now"
couchbase-cli rebalance -c 10.221.238.100:8091 \
--username admin \
--password admin1  >> $MESSAGE_LOG

mail -s "Rebalance command issued after server is added " $HOT_CONTACTS <  $MESSAGE_LOG
