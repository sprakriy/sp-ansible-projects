#!/bin/bash
cd /home/ansible/shankar_ansible_projects/roles/add_cb_node
ansible-playbook -i hosts_703 add_cb_node.yml --extra-vars ansible_sudo_pass=dbadmin_qwE1@#

