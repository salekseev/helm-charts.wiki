# SpiceDB Helm Chart Documentation

[![Helm Chart CI](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml/badge.svg)](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml)

Welcome to the official documentation for the SpiceDB Helm chart! This production-ready Helm chart enables you to deploy [SpiceDB](https://authzed.com/spicedb) - an open source, Google Zanzibar-inspired permissions database for fine-grained authorization at scale.

> **Navigation**: [[Home|← Back to Repository Home]]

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

- **[[SpiceDB-Quick-Start|Quick Start]]** - Get SpiceDB running in minutes
- **[[SpiceDB-Configuration-Presets|Configuration (Presets)]]** - Choose the right preset for your deployment
- **[Values Reference](https://github.com/salekseev/helm-charts/blob/master/charts/spicedb/values.yaml)** - Complete configuration options

### For Production Deployments

- **[[SpiceDB-Guides-Production-Index|Production Guide]]** - Best practices for production deployments
- **[[SpiceDB-Guides-Security-Index|Security Guide]]** - Security hardening and compliance
- **[[SpiceDB-Guides-Troubleshooting-Index|Troubleshooting Guide]]** - Common issues and solutions

### For Migration

- **[[SpiceDB-Migration-Operator-Comparison|Operator Comparison]]** - Feature comparison with Kubernetes operator
- **[[SpiceDB-Migration-Operator-to-Helm-Index|Operator to Helm Migration]]** - Migrate from operator to Helm
- **[[SpiceDB-Migration-Helm-to-Operator-Index|Helm to Operator Migration]]** - Migrate from Helm to operator

### For Operations

- **[[SpiceDB-Operations-Status-Script|Status Script]]** - Monitor deployment health
- **[[SpiceDB-Guides-Upgrading|Upgrading]]** - Version upgrade procedures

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

See the **[[SpiceDB-Quick-Start|Quick Start]]** guide for detailed setup instructions.

## Configuration Presets

This chart includes 3 production-ready presets:

| Preset | Use Case | Replicas | Datastore | Features |
|--------|----------|----------|-----------|----------|
| `development.yaml` | Local development | 1 | Memory | Minimal resources |
| `production-postgres.yaml` | Production PostgreSQL | 2-5 (HPA) | PostgreSQL | TLS, PDB, HPA, anti-affinity, topology spread |
| `production-cockroachdb.yaml` | Production CockroachDB | 2 | CockroachDB | mTLS dispatch, distributed (matches operator defaults) |

Learn more in the **[[SpiceDB-Configuration-Presets|Configuration (Presets)]]** guide.

## Documentation Navigation

### Getting Started

- **[[SpiceDB-Quick-Start|Quick Start]]** - Installation and first deployment
- **[[SpiceDB-Configuration-Presets|Configuration (Presets)]]** - Production-ready configurations
- **[Values Reference](https://github.com/salekseev/helm-charts/blob/master/charts/spicedb/values.yaml)** - Complete configuration options

### Deployment Guides

- **[[SpiceDB-Guides-Production-Index|Production Guide]]** - Production deployment best practices
  - [[SpiceDB-Guides-Production-Infrastructure|Infrastructure Requirements]]
  - [[SpiceDB-Guides-Production-High-Availability|High Availability Configuration]]
  - [[SpiceDB-Guides-Production-PostgreSQL-Deployment|PostgreSQL Deployment]]
  - [[SpiceDB-Guides-Production-CockroachDB-Deployment|CockroachDB Deployment]]
  - [[SpiceDB-Guides-Production-TLS-Certificates|TLS Certificates]]
- **[[SpiceDB-Guides-Security-Index|Security Guide]]** - Security hardening and compliance
  - [[SpiceDB-Guides-Security-Authentication|Authentication]]
  - [[SpiceDB-Guides-Security-TLS-Configuration|TLS Configuration]]
  - [[SpiceDB-Guides-Security-Network-Security|Network Security]]
  - [[SpiceDB-Guides-Security-Pod-Security|Pod Security]]
  - [[SpiceDB-Guides-Security-Compliance|Compliance]]
- **[[SpiceDB-Guides-Troubleshooting-Index|Troubleshooting Guide]]** - Common issues and solutions
  - [[SpiceDB-Guides-Troubleshooting-Connection-Issues|Connection Issues]]
  - [[SpiceDB-Guides-Troubleshooting-TLS-Errors|TLS Errors]]
  - [[SpiceDB-Guides-Troubleshooting-Performance-Issues|Performance Issues]]
  - [[SpiceDB-Guides-Troubleshooting-Pod-Scheduling|Pod Scheduling]]
  - [[SpiceDB-Guides-Troubleshooting-Migration-Failures|Migration Failures]]
  - [[SpiceDB-Guides-Troubleshooting-Diagnostic-Commands|Diagnostic Commands]]
- **[[SpiceDB-Guides-Upgrading|Upgrading]]** - Version upgrade procedures

### Migration Guides

- **[[SpiceDB-Migration-Operator-Comparison|Operator Comparison]]** - Feature comparison with Kubernetes operator
- **[[SpiceDB-Migration-Operator-to-Helm-Index|Operator to Helm Migration]]** - Step-by-step migration from operator
  - [[SpiceDB-Migration-Operator-to-Helm-Prerequisites|Prerequisites]]
  - [[SpiceDB-Migration-Operator-to-Helm-Step-by-Step|Step-by-Step Guide]]
  - [[SpiceDB-Migration-Operator-to-Helm-Configuration-Conversion|Configuration Conversion]]
  - [[SpiceDB-Migration-Operator-to-Helm-Post-Migration|Post-Migration]]
  - [[SpiceDB-Migration-Operator-to-Helm-Troubleshooting|Troubleshooting]]
- **[[SpiceDB-Migration-Helm-to-Operator-Index|Helm to Operator Migration]]** - Step-by-step migration to operator
  - [[SpiceDB-Migration-Helm-to-Operator-Prerequisites|Prerequisites]]
  - [[SpiceDB-Migration-Helm-to-Operator-Step-by-Step|Step-by-Step Guide]]
  - [[SpiceDB-Migration-Helm-to-Operator-Configuration-Conversion|Configuration Conversion]]
  - [[SpiceDB-Migration-Helm-to-Operator-Post-Migration|Post-Migration]]
  - [[SpiceDB-Migration-Helm-to-Operator-Troubleshooting|Troubleshooting]]

### Operations

- **[[SpiceDB-Operations-Status-Script|Status Script]]** - Monitor deployment health and status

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

See **[[SpiceDB-Operations-Status-Script|Status Script]]** for more details.

### Upgrade to Latest Version

```bash
helm repo update
helm upgrade spicedb salekseev/spicedb \
  -f values-presets/production-postgres.yaml \
  --set config.existingSecret=spicedb-config
```

See **[[SpiceDB-Guides-Upgrading|Upgrading]]** for detailed upgrade procedures.

### Enable Metrics

```bash
helm upgrade spicedb salekseev/spicedb \
  --set metrics.enabled=true \
  --set metrics.serviceMonitor.enabled=true
```

See **[[SpiceDB-Guides-Production-Index|Production Guide]]** for monitoring setup.

### Configure High Availability

```bash
helm upgrade spicedb salekseev/spicedb \
  -f values-presets/production-postgres.yaml \
  --set autoscaling.enabled=true \
  --set autoscaling.minReplicas=2 \
  --set autoscaling.maxReplicas=5
```

See **[[SpiceDB-Guides-Production-Index|Production Guide]]** for HA configuration.

## Next Steps

1. **New to SpiceDB?** Start with the **[[SpiceDB-Quick-Start|Quick Start]]** guide
2. **Planning production deployment?** Review the **[[SpiceDB-Guides-Production-Index|Production Guide]]** and **[[SpiceDB-Guides-Security-Index|Security Guide]]**
3. **Migrating from operator?** Check the **[[SpiceDB-Migration-Operator-to-Helm-Index|Operator to Helm Migration]]** guide
4. **Need help?** Visit the **[[SpiceDB-Guides-Troubleshooting-Index|Troubleshooting Guide]]** or open an [issue](https://github.com/salekseev/helm-charts/issues)

## Chart Information

- **Chart Version**: 2.0.1
- **App Version**: v1.37.1
- **Source**: [GitHub](https://github.com/salekseev/helm-charts/tree/master/charts/spicedb)
- **Artifact Hub**: [View on Artifact Hub](https://artifacthub.io/packages/search?org=salekseev)

## License

Apache 2.0 License. See [LICENSE](https://github.com/salekseev/helm-charts/blob/master/LICENSE) for full details.

---

**Generated with ❤️ for the SpiceDB community**
