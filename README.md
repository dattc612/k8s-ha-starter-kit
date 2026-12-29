# K8S HA Starter Kit

Hands-on lab to learn High Availability (HA) Kubernetes (`kubeadm` + stacked `etcd` + HAProxy TCP load balancing) and prepare for the Certified Kubernetes Administrator (CKA) exam.
This is based on doc https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/high-availability/
![Architecture Diagram](https://kubernetes.io/images/kubeadm/kubeadm-ha-topology-stacked-etcd.svg)

## Quick Start with make commands

1. Provision virtual machines with KVM
2. Configure HA proxy
3. Setup control-plans and worker node

```makefile
kvm-up:
	ANSIBLE_CONFIG=./ansible.cfg ANSIBLE_ROLES_PATH=./roles ansible-playbook playbooks/00-vms.yml -K

kvm-down:
	ANSIBLE_CONFIG=./ansible.cfg ANSIBLE_ROLES_PATH=./roles ansible-playbook playbooks/01-destroy-vms.yml -K

k8s-haproxy-up:
	ANSIBLE_CONFIG=./ansible.cfg ANSIBLE_ROLES_PATH=./roles ansible-playbook playbooks/02-haproxy.yml

k8s-up:
	ANSIBLE_CONFIG=./ansible.cfg ANSIBLE_ROLES_PATH=./roles ansible-playbook playbooks/03-k8s-ha.yml -v
```
