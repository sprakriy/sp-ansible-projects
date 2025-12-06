#!/bin/bash
cd /home/ansible/shankar_ansible_projects/roles/cmh_stop_couchbase_non_prod
ansible-playbook -i hosts_non_prod cmh_stop_couchbase_non_prod.yml --extra-vars ansible_sudo_pass=dbadmin_qwE1@#

