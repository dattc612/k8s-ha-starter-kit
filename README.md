# K8S HA Starter Kit

Hands-on lab to learn High Availability (HA) Kubernetes (`kubeadm` + HAProxy TCP load balancing + (stacked or external `etcd`) ) and prepare for the Certified Kubernetes Administrator (CKA) exam.

Based on the official Kubernetes docs: https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/high-availability/

<p align="center">
  <img src="https://kubernetes.io/images/kubeadm/kubeadm-ha-topology-stacked-etcd.svg" alt="Stacked etcd Architecture Diagram" width="49%" />
  <img src="https://kubernetes.io/images/kubeadm/kubeadm-ha-topology-external-etcd.svg" alt="External etcd Architecture Diagram" width="49%" />
</p>

## Supported Modes

- **Stacked etcd (default):** 1 HAProxy LB, 2 control planes (with local etcd), 1 worker.
- **External etcd:** 1 HAProxy LB, 2 control planes, 1 worker, and 3 dedicated external etcd nodes.

## Quick Start with Make

### One-command cluster setup

```bash
# Stacked etcd
make cluster-stacked

# External etcd
make cluster-external-etcd
```

### Step-by-step targets

#### Stacked etcd mode

```bash
make kvm-up-stacked
make k8s-haproxy-up
make k8s-up-stacked
```

#### External etcd mode

```bash
make kvm-up-external-etcd
make k8s-haproxy-up
make k8s-up-external-etcd
```

### Cleanup

```bash
make kvm-down-all
```
