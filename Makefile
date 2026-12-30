EXTERNAL_ETCD ?= false
ANSIBLE_PLAYBOOK := ANSIBLE_CONFIG=./ansible.cfg ansible-playbook
K8S_LIMIT := $(if $(filter true 1 yes,$(EXTERNAL_ETCD)),control_planes:workers:etcd,control_planes:workers)

.PHONY: kvm-up kvm-down k8s-haproxy-up k8s-up \
	kvm-up-stacked k8s-up-stacked cluster-stacked \
	kvm-up-external-etcd k8s-up-external-etcd cluster-external-etcd

kvm-up:
	$(ANSIBLE_PLAYBOOK) playbooks/00-vms.yml -K -e enable_external_etcd=$(EXTERNAL_ETCD)

kvm-down:
	$(ANSIBLE_PLAYBOOK) playbooks/01-destroy-vms.yml -K -e enable_external_etcd=$(EXTERNAL_ETCD)

kvm-down-all:
	$(ANSIBLE_PLAYBOOK) playbooks/01-destroy-vms.yml -K -e enable_external_etcd=true

k8s-haproxy-up:
	$(ANSIBLE_PLAYBOOK) playbooks/02-haproxy.yml

k8s-up:
	$(ANSIBLE_PLAYBOOK) playbooks/03-k8s-ha.yml -v --limit $(K8S_LIMIT) -e enable_external_etcd=$(EXTERNAL_ETCD)

# Stacked etcd mode (default: LB + control planes + workers)
kvm-up-stacked:
	$(MAKE) kvm-up EXTERNAL_ETCD=false

k8s-up-stacked:
	$(MAKE) k8s-up EXTERNAL_ETCD=false

cluster-stacked: kvm-up-stacked k8s-haproxy-up k8s-up-stacked

# External etcd mode (LB + control planes + workers + 3 etcd nodes)
kvm-up-external-etcd:
	$(MAKE) kvm-up EXTERNAL_ETCD=true

k8s-up-external-etcd:
	$(MAKE) k8s-up EXTERNAL_ETCD=true

cluster-external-etcd: kvm-up-external-etcd k8s-haproxy-up k8s-up-external-etcd
