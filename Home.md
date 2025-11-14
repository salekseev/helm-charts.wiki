# Welcome to the SpiceDB Helm Chart Wiki

[![Helm Chart CI](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml/badge.svg)](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml)

Welcome to the official documentation for the SpiceDB Helm chart! This production-ready Helm chart enables you to deploy [SpiceDB](https://authzed.com/spicedb) - an open source, Google Zanzibar-inspired permissions database for fine-grained authorization at scale.

## Why SpiceDB Helm Chart?

This chart provides **operator parity** with feature-complete capabilities validated against the official SpiceDB Kubernetes operator, while offering the simplicity and flexibility of Helm-based deployments.

### Key Features

- **Operator Parity**: Feature-complete with the SpiceDB Kubernetes operator (validated against source)
- **HA by Default**: 2 replicas with dispatch enabled (basic HA, matches operator)
- **Configuration Presets**: 3 production-ready presets for common deployment scenarios
- **Migration Tracking**: Automatic migration state tracking with validation hooks
- **Cloud Integration**: AWS EKS Pod Identity, GCP Workload Identity, Azure Workload Identity support
- **High Availability**: Auto-scaling, pod anti-affinity, topology spread constraints
- **Security**: Comprehensive TLS/mTLS, NetworkPolicy, RBAC, Pod Security Standards
- **Observability**: Prometheus metrics, health probes, status monitoring script

## Quick Links

### For New Users

- **[[Quick Start]]** - Get SpiceDB running in minutes
- **[[Configuration (Presets)]]** - Choose the right preset for your deployment
- **[Values Reference](https://github.com/salekseev/helm-charts/blob/master/charts/spicedb/values.yaml)** - Complete configuration options

### For Production Deployments

- **[[Production Guide]]** - Best practices for production deployments
- **[[Security Guide]]** - Security hardening and compliance
- **[[Troubleshooting Guide]]** - Common issues and solutions

### For Migration

- **[[Operator Comparison]]** - Feature comparison with Kubernetes operator
- **[[Operator to Helm Migration]]** - Migrate from operator to Helm
- **[[Helm to Operator Migration]]** - Migrate from Helm to operator

### For Operations

- **[[Status Script]]** - Monitor deployment health
- **[[Upgrading]]** - Version upgrade procedures

## Quick Start

Choose your deployment scenario:

### Development (Memory Datastore)

```bash
helm install spicedb oci://ghcr.io/salekseev/helm-charts/spicedb \
  -f values-presets/development.yaml
```

### Production with PostgreSQL

```bash
# Create secret with credentials
kubectl create secret generic spicedb-config \
  --from-literal=preshared-key="$(openssl rand -base64 32)" \
  --from-literal=datastore-uri="postgresql://user:password@postgres:5432/spicedb"

# Install with production preset
helm install spicedb oci://ghcr.io/salekseev/helm-charts/spicedb \
  -f values-presets/production-postgres.yaml \
  --set config.existingSecret=spicedb-config
```

See the **[[Quick Start]]** guide for detailed setup instructions.

## Configuration Presets

This chart includes 3 production-ready presets:

| Preset | Use Case | Replicas | Datastore | Features |
|--------|----------|----------|-----------|----------|
| `development.yaml` | Local development | 1 | Memory | Minimal resources |
| `production-postgres.yaml` | Production PostgreSQL | 2-5 (HPA) | PostgreSQL | TLS, PDB, HPA, anti-affinity, topology spread |
| `production-cockroachdb.yaml` | Production CockroachDB | 2 | CockroachDB | mTLS dispatch, distributed (matches operator defaults) |

Learn more in the **[[Configuration (Presets)]]** guide.

## Documentation Navigation

### Getting Started

- **[[Quick Start]]** - Installation and first deployment
- **[[Configuration (Presets)]]** - Production-ready configurations
- **[Values Reference](https://github.com/salekseev/helm-charts/blob/master/charts/spicedb/values.yaml)** - Complete configuration options

### Deployment Guides

- **[[Production Guide]]** - Production deployment best practices
- **[[Security Guide]]** - Security hardening and compliance
- **[[Troubleshooting Guide]]** - Common issues and solutions
- **[[Upgrading]]** - Version upgrade procedures

### Migration Guides

- **[[Operator Comparison]]** - Feature comparison with Kubernetes operator
- **[[Operator to Helm Migration]]** - Step-by-step migration from operator
- **[[Helm to Operator Migration]]** - Step-by-step migration to operator

### Operations

- **[[Status Script]]** - Monitor deployment health and status

## Minimum Requirements

- Kubernetes 1.19+
- Helm 3.8+
- For production: PostgreSQL 11+ or CockroachDB 20.2+

## Installation Methods

### OCI Registry (Recommended)

```bash
helm install spicedb oci://ghcr.io/salekseev/helm-charts/spicedb
```

### Helm Repository

```bash
helm repo add salekseev https://salekseev.github.io/helm-charts
helm repo update
helm install spicedb salekseev/spicedb
```

## Support & Community

### Documentation

- **[SpiceDB Official Documentation](https://authzed.com/docs)** - Comprehensive SpiceDB documentation
- **[This Wiki](https://github.com/salekseev/helm-charts/wiki)** - Helm chart specific documentation
- **[Chart Repository](https://github.com/salekseev/helm-charts)** - Source code and examples

### Getting Help

- **[GitHub Issues](https://github.com/salekseev/helm-charts/issues)** - Report bugs or request features
- **[SpiceDB GitHub](https://github.com/authzed/spicedb)** - SpiceDB core project
- **[SpiceDB Discord](https://authzed.com/discord)** - Community chat and support

### Contributing

Contributions are welcome! Please see the [repository](https://github.com/salekseev/helm-charts) for contribution guidelines.

## Common Tasks

### Check Deployment Status

```bash
./scripts/status.sh --namespace spicedb --release spicedb
```

See **[[Status Script]]** for more details.

### Upgrade to Latest Version

```bash
helm repo update
helm upgrade spicedb salekseev/spicedb \
  -f values-presets/production-postgres.yaml \
  --set config.existingSecret=spicedb-config
```

See **[[Upgrading]]** for detailed upgrade procedures.

### Enable Metrics

```bash
helm upgrade spicedb salekseev/spicedb \
  --set metrics.enabled=true \
  --set metrics.serviceMonitor.enabled=true
```

See **[[Production Guide]]** for monitoring setup.

### Configure High Availability

```bash
helm upgrade spicedb salekseev/spicedb \
  -f values-presets/production-postgres.yaml \
  --set autoscaling.enabled=true \
  --set autoscaling.minReplicas=2 \
  --set autoscaling.maxReplicas=5
```

See **[[Production Guide]]** for HA configuration.

## Next Steps

1. **New to SpiceDB?** Start with the **[[Quick Start]]** guide
2. **Planning production deployment?** Review the **[[Production Guide]]** and **[[Security Guide]]**
3. **Migrating from operator?** Check the **[[Operator to Helm Migration]]** guide
4. **Need help?** Visit the **[[Troubleshooting Guide]]** or open an [issue](https://github.com/salekseev/helm-charts/issues)

## License

Apache 2.0 License. See [LICENSE](https://github.com/salekseev/helm-charts/blob/master/LICENSE) for full details.

---

**Generated with ❤️ for the SpiceDB community**
