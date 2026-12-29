kvm-up:
	ANSIBLE_CONFIG=./ansible.cfg ansible-playbook playbooks/00-vms.yml -K

kvm-down:
	ANSIBLE_CONFIG=./ansible.cfg ansible-playbook playbooks/01-destroy-vms.yml -K 

k8s-up:
	ANSIBLE_CONFIG=./ansible.cfg ansible-playbook playbooks/03-k8s-ha.yml -v

k8s-haproxy-up:
	ANSIBLE_CONFIG=./ansible.cfg ansible-playbook playbooks/02-haproxy.yml
