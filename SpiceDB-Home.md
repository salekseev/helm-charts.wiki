# SpiceDB Helm Chart Documentation

[![Helm Chart CI](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml/badge.svg)](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml)

Welcome to the official documentation for the SpiceDB Helm chart! This production-ready Helm chart enables you to deploy [SpiceDB](https://authzed.com/spicedb) - an open source, Google Zanzibar-inspired permissions database for fine-grained authorization at scale.

> **Navigation**: [← Back to Repository Home](Home)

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

- **[Quick Start](SpiceDB-Quick-Start)** - Get SpiceDB running in minutes
- **[Configuration (Presets)](SpiceDB-Configuration-Presets)** - Choose the right preset for your deployment
- **[Values Reference](https://github.com/salekseev/helm-charts/blob/master/charts/spicedb/values.yaml)** - Complete configuration options

### For Production Deployments

- **[Production Guide](SpiceDB-Guides-Production-Index)** - Best practices for production deployments
- **[Security Guide](SpiceDB-Guides-Security-Index)** - Security hardening and compliance
- **[Troubleshooting Guide](SpiceDB-Guides-Troubleshooting-Index)** - Common issues and solutions

### For Migration

- **[Operator Comparison](SpiceDB-Migration-Operator-Comparison)** - Feature comparison with Kubernetes operator
- **[Operator to Helm Migration](SpiceDB-Migration-Operator-to-Helm-Index)** - Migrate from operator to Helm
- **[Helm to Operator Migration](SpiceDB-Migration-Helm-to-Operator-Index)** - Migrate from Helm to operator

### For Operations

- **[Status Script](SpiceDB-Operations-Status-Script)** - Monitor deployment health
- **[Upgrading](SpiceDB-Guides-Upgrading)** - Version upgrade procedures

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

See the **[Quick Start](SpiceDB-Quick-Start)** guide for detailed setup instructions.

## Configuration Presets

This chart includes 3 production-ready presets:

| Preset | Use Case | Replicas | Datastore | Features |
|--------|----------|----------|-----------|----------|
| `development.yaml` | Local development | 1 | Memory | Minimal resources |
| `production-postgres.yaml` | Production PostgreSQL | 2-5 (HPA) | PostgreSQL | TLS, PDB, HPA, anti-affinity, topology spread |
| `production-cockroachdb.yaml` | Production CockroachDB | 2 | CockroachDB | mTLS dispatch, distributed (matches operator defaults) |

Learn more in the **[Configuration (Presets)](SpiceDB-Configuration-Presets)** guide.

## Documentation Navigation

### Getting Started

- **[Quick Start](SpiceDB-Quick-Start)** - Installation and first deployment
- **[Configuration (Presets)](SpiceDB-Configuration-Presets)** - Production-ready configurations
- **[Values Reference](https://github.com/salekseev/helm-charts/blob/master/charts/spicedb/values.yaml)** - Complete configuration options

### Deployment Guides

- **[Production Guide](SpiceDB-Guides-Production-Index)** - Production deployment best practices
  - [Infrastructure Requirements](SpiceDB-Guides-Production-Infrastructure)
  - [High Availability Configuration](SpiceDB-Guides-Production-High-Availability)
  - [PostgreSQL Deployment](SpiceDB-Guides-Production-PostgreSQL-Deployment)
  - [CockroachDB Deployment](SpiceDB-Guides-Production-CockroachDB-Deployment)
  - [TLS Certificates](SpiceDB-Guides-Production-TLS-Certificates)
- **[Security Guide](SpiceDB-Guides-Security-Index)** - Security hardening and compliance
  - [Authentication](SpiceDB-Guides-Security-Authentication)
  - [TLS Configuration](SpiceDB-Guides-Security-TLS-Configuration)
  - [Network Security](SpiceDB-Guides-Security-Network-Security)
  - [Pod Security](SpiceDB-Guides-Security-Pod-Security)
  - [Compliance](SpiceDB-Guides-Security-Compliance)
- **[Troubleshooting Guide](SpiceDB-Guides-Troubleshooting-Index)** - Common issues and solutions
  - [Connection Issues](SpiceDB-Guides-Troubleshooting-Connection-Issues)
  - [TLS Errors](SpiceDB-Guides-Troubleshooting-TLS-Errors)
  - [Performance Issues](SpiceDB-Guides-Troubleshooting-Performance-Issues)
  - [Pod Scheduling](SpiceDB-Guides-Troubleshooting-Pod-Scheduling)
  - [Migration Failures](SpiceDB-Guides-Troubleshooting-Migration-Failures)
  - [Diagnostic Commands](SpiceDB-Guides-Troubleshooting-Diagnostic-Commands)
- **[Upgrading](SpiceDB-Guides-Upgrading)** - Version upgrade procedures

### Migration Guides

- **[Operator Comparison](SpiceDB-Migration-Operator-Comparison)** - Feature comparison with Kubernetes operator
- **[Operator to Helm Migration](SpiceDB-Migration-Operator-to-Helm-Index)** - Step-by-step migration from operator
  - [Prerequisites](SpiceDB-Migration-Operator-to-Helm-Prerequisites)
  - [Step-by-Step Guide](SpiceDB-Migration-Operator-to-Helm-Step-by-Step)
  - [Configuration Conversion](SpiceDB-Migration-Operator-to-Helm-Configuration-Conversion)
  - [Post-Migration](SpiceDB-Migration-Operator-to-Helm-Post-Migration)
  - [Troubleshooting](SpiceDB-Migration-Operator-to-Helm-Troubleshooting)
- **[Helm to Operator Migration](SpiceDB-Migration-Helm-to-Operator-Index)** - Step-by-step migration to operator
  - [Prerequisites](SpiceDB-Migration-Helm-to-Operator-Prerequisites)
  - [Step-by-Step Guide](SpiceDB-Migration-Helm-to-Operator-Step-by-Step)
  - [Configuration Conversion](SpiceDB-Migration-Helm-to-Operator-Configuration-Conversion)
  - [Post-Migration](SpiceDB-Migration-Helm-to-Operator-Post-Migration)
  - [Troubleshooting](SpiceDB-Migration-Helm-to-Operator-Troubleshooting)

### Operations

- **[Status Script](SpiceDB-Operations-Status-Script)** - Monitor deployment health and status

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

See **[Status Script](SpiceDB-Operations-Status-Script)** for more details.

### Upgrade to Latest Version

```bash
helm repo update
helm upgrade spicedb salekseev/spicedb \
  -f values-presets/production-postgres.yaml \
  --set config.existingSecret=spicedb-config
```

See **[Upgrading](SpiceDB-Guides-Upgrading)** for detailed upgrade procedures.

### Enable Metrics

```bash
helm upgrade spicedb salekseev/spicedb \
  --set metrics.enabled=true \
  --set metrics.serviceMonitor.enabled=true
```

See **[Production Guide](SpiceDB-Guides-Production-Index)** for monitoring setup.

### Configure High Availability

```bash
helm upgrade spicedb salekseev/spicedb \
  -f values-presets/production-postgres.yaml \
  --set autoscaling.enabled=true \
  --set autoscaling.minReplicas=2 \
  --set autoscaling.maxReplicas=5
```

See **[Production Guide](SpiceDB-Guides-Production-Index)** for HA configuration.

## Next Steps

1. **New to SpiceDB?** Start with the **[Quick Start](SpiceDB-Quick-Start)** guide
2. **Planning production deployment?** Review the **[Production Guide](SpiceDB-Guides-Production-Index)** and **[Security Guide](SpiceDB-Guides-Security-Index)**
3. **Migrating from operator?** Check the **[Operator to Helm Migration](SpiceDB-Migration-Operator-to-Helm-Index)** guide
4. **Need help?** Visit the **[Troubleshooting Guide](SpiceDB-Guides-Troubleshooting-Index)** or open an [issue](https://github.com/salekseev/helm-charts/issues)

## Chart Information

- **Chart Version**: 2.0.1
- **App Version**: v1.37.1
- **Source**: [GitHub](https://github.com/salekseev/helm-charts/tree/master/charts/spicedb)
- **Artifact Hub**: [View on Artifact Hub](https://artifacthub.io/packages/search?org=salekseev)

## License

Apache 2.0 License. See [LICENSE](https://github.com/salekseev/helm-charts/blob/master/LICENSE) for full details.

---

**Generated with ❤️ for the SpiceDB community**
