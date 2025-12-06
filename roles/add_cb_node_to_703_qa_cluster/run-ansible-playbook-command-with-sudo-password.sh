#!/bin/bash
cd /home/ansible/shankar_ansible_projects/roles/add_cb_node_to_703_qa_cluster
ansible-playbook -i hosts add_cb_node_703_qa.yml --extra-vars ansible_sudo_pass=dbadmin_qwE1@#

