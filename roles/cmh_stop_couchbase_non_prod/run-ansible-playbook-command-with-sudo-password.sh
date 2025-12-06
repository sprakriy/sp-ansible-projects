#!/bin/bash
cd /home/ansible/shankar_ansible_projects/roles/add_cb_node
[ansible@AUS-LNDBANSCP-01 add_cb_node]$ ansible-playbook -i hosts add_cb_node.yml --extra-vars ansible_sudo_pass=dbadmin_qwE1@#

Following is the output

PLAY [servers] *********************************************************************************************************

TASK [Gathering Facts] *************************************************************************************************
ok: [10.223.162.152]
ok: [10.223.34.214]
ok: [10.223.34.201]
ok: [10.223.162.225]
ok: [10.223.34.75]
ok: [10.223.162.190]
ok: [10.223.162.213]

TASK [../add_cb_node : Copy systemd service file to server] ************************************************************
changed: [10.223.34.214]
changed: [10.223.162.152]
changed: [10.223.34.201]

TASK [../add_cb_node : Copy script to server] **************************************************************************
changed: [10.223.34.214]

TASK [../add_cb_node : Copy systemd service file to server] ************************************************************
changed: [10.223.162.225]
changed: [10.223.34.75]
changed: [10.223.162.190]
changed: [10.223.162.213]

TASK [../add_cb_node : Copy script to server] **************************************************************************
changed: [10.223.34.201]
changed: [10.223.162.152]
changed: [10.223.162.225]
changed: [10.223.34.75]
changed: [10.223.162.190]
changed: [10.223.162.213]

PLAY RECAP *************************************************************************************************************
10.223.162.152             : ok=3    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
10.223.162.190             : ok=3    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
10.223.162.213             : ok=3    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
10.223.162.225             : ok=3    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
10.223.34.201              : ok=3    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
10.223.34.214              : ok=3    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
10.223.34.75               : ok=3    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

