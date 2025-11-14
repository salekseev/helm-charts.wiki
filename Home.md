# Welcome to the Helm Charts Wiki

[![Helm Chart CI](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml/badge.svg)](https://github.com/salekseev/helm-charts/actions/workflows/ci-unit.yaml)

Welcome to the official documentation for production-ready Helm charts maintained in this repository. This wiki provides comprehensive guides, configuration references, and best practices for deploying and operating applications in Kubernetes.

## Available Charts

### SpiceDB

Production-ready Helm chart for [SpiceDB](https://authzed.com/spicedb) - an open source, Google Zanzibar-inspired permissions database for fine-grained authorization at scale.

**Features**:
- Operator parity with SpiceDB Kubernetes operator
- High availability with auto-scaling
- Comprehensive security (TLS/mTLS, NetworkPolicy, RBAC)
- Cloud provider integrations (AWS, GCP, Azure)
- Production-ready configuration presets

**Documentation**: [[SpiceDB-Home|SpiceDB Chart Documentation]]

**Quick Start**:
```bash
# Development with memory datastore
helm install spicedb oci://ghcr.io/salekseev/helm-charts/spicedb \
  -f values-presets/development.yaml

# Production with PostgreSQL
helm install spicedb oci://ghcr.io/salekseev/helm-charts/spicedb \
  -f values-presets/production-postgres.yaml
```

**Version**: 2.x.x | **Chart Version**: 2.x.x | **App Version**: v1.x.x

**Links**:
- [Chart Source](https://github.com/salekseev/helm-charts/tree/master/charts/spicedb)
- [Values Reference](https://github.com/salekseev/helm-charts/blob/master/charts/spicedb/values.yaml)
- [[SpiceDB-Quick-Start|Quick Start Guide]]
- [[SpiceDB-Guides-Production-Index|Production Guide]]

---

## Repository Information

### Installation Methods

All charts in this repository can be installed via OCI registry or traditional Helm repository.

#### OCI Registry (Recommended)

```bash
# SpiceDB
helm install spicedb oci://ghcr.io/salekseev/helm-charts/spicedb

# Future charts
helm install <chart-name> oci://ghcr.io/salekseev/helm-charts/<chart-name>
```

#### Helm Repository

```bash
# Add repository
helm repo add salekseev https://salekseev.github.io/helm-charts
helm repo update

# Install charts
helm install spicedb salekseev/spicedb
helm install <chart-name> salekseev/<chart-name>
```

### Requirements

- **Kubernetes**: 1.19+
- **Helm**: 3.8+
- **kubectl**: Compatible with your Kubernetes version

### Chart Development Standards

All charts in this repository follow these standards:

- **Production-Ready**: Tested and validated for production use
- **Best Practices**: Follow Helm and Kubernetes best practices
- **Security**: Implement security hardening by default
- **Documentation**: Comprehensive guides and examples
- **CI/CD**: Automated testing and validation
- **Versioning**: Semantic versioning with changelog
- **Configuration**: Sensible defaults with extensive customization

## Documentation Structure

Each chart has its own documentation namespace:

```
Home.md                           # This page - repository landing
├── {ChartName}-Home.md           # Chart-specific landing page
├── {ChartName}-Quick-Start.md    # Getting started guide
├── {ChartName}-Configuration.md  # Configuration reference
├── {ChartName}-Guides-*.md       # Deployment guides
├── {ChartName}-Migration-*.md    # Migration guides
└── {ChartName}-Operations-*.md   # Operations guides
```

### Example: SpiceDB Documentation

- [[SpiceDB-Home|SpiceDB Home]] - SpiceDB chart documentation hub
- [[SpiceDB-Quick-Start|Quick Start]] - Get SpiceDB running in minutes
- [[SpiceDB-Configuration-Presets|Configuration]] - Production-ready presets
- [[SpiceDB-Guides-Production-Index|Production Guide]] - Production deployment best practices
- [[SpiceDB-Guides-Security-Index|Security Guide]] - Security hardening and compliance
- [[SpiceDB-Guides-Troubleshooting-Index|Troubleshooting]] - Common issues and solutions

## Common Tasks

### List Available Charts

```bash
# Search in Helm repository
helm search repo salekseev

# Output:
# NAME                 CHART VERSION  APP VERSION  DESCRIPTION
# salekseev/spicedb    2.0.1         v1.37.1      Production-ready SpiceDB Helm chart
```

### View Chart Information

```bash
# Show chart details
helm show chart oci://ghcr.io/salekseev/helm-charts/spicedb

# Show default values
helm show values oci://ghcr.io/salekseev/helm-charts/spicedb

# Show README
helm show readme oci://ghcr.io/salekseev/helm-charts/spicedb
```

### Install a Chart

```bash
# Basic installation
helm install <release-name> oci://ghcr.io/salekseev/helm-charts/<chart-name>

# With custom values
helm install <release-name> oci://ghcr.io/salekseev/helm-charts/<chart-name> \
  -f custom-values.yaml

# With preset configuration
helm install <release-name> oci://ghcr.io/salekseev/helm-charts/<chart-name> \
  -f values-presets/production.yaml
```

### Upgrade a Chart

```bash
# Update repository
helm repo update

# Upgrade to latest version
helm upgrade <release-name> salekseev/<chart-name> \
  -f custom-values.yaml

# Upgrade with specific version
helm upgrade <release-name> salekseev/<chart-name> \
  --version 2.0.0 \
  -f custom-values.yaml
```

## Support & Community

### Getting Help

- **[GitHub Issues](https://github.com/salekseev/helm-charts/issues)** - Report bugs or request features
- **[Discussions](https://github.com/salekseev/helm-charts/discussions)** - Ask questions and share ideas
- **[This Wiki](https://github.com/salekseev/helm-charts/wiki)** - Comprehensive documentation

### Chart-Specific Support

Each chart may have additional support channels. See the chart-specific home page for details.

### Contributing

Contributions are welcome! Please see the [repository](https://github.com/salekseev/helm-charts) for:
- Contribution guidelines
- Development setup
- Testing procedures
- Code of conduct

## Project Goals

This repository aims to provide:

1. **Production-Ready Charts**: Thoroughly tested and validated for production use
2. **Best Practices**: Implementation of Kubernetes and Helm best practices
3. **Comprehensive Documentation**: Detailed guides and examples
4. **Security First**: Security hardening and compliance out of the box
5. **Operational Excellence**: Observability, monitoring, and debugging tools
6. **Community Driven**: Open source with community contributions

## Chart Status

| Chart | Status | Version | App Version | Documentation |
|-------|--------|---------|-------------|---------------|
| **SpiceDB** | ✅ Stable | 2.0.1 | v1.37.1 | [[SpiceDB-Home\|View Docs]] |

Legend:
- ✅ **Stable**: Production-ready, actively maintained
- 🚧 **Beta**: Feature-complete, testing in progress
- 🔬 **Alpha**: Early development, experimental

## Quick Navigation

### By Use Case

**Getting Started**:
- New to Helm? See [Helm Documentation](https://helm.sh/docs/)
- New to Kubernetes? See [Kubernetes Documentation](https://kubernetes.io/docs/)
- Ready to deploy? Choose your chart above

**Production Deployments**:
- [[SpiceDB-Guides-Production-Index|SpiceDB Production Guide]]

**Security & Compliance**:
- [[SpiceDB-Guides-Security-Index|SpiceDB Security Guide]]

**Operations**:
- [[SpiceDB-Operations-Status-Script|SpiceDB Status Monitoring]]

**Troubleshooting**:
- [[SpiceDB-Guides-Troubleshooting-Index|SpiceDB Troubleshooting]]

### By Activity

**Installing a Chart**:
1. Choose your chart from the list above
2. Review the chart's Quick Start guide
3. Choose appropriate configuration preset
4. Follow installation instructions

**Upgrading a Chart**:
1. Review chart's upgrade guide
2. Check breaking changes in changelog
3. Update values if needed
4. Perform upgrade with backup plan

**Migrating Between Deployment Methods**:
- [[SpiceDB-Migration-Operator-to-Helm-Index|SpiceDB: Operator to Helm]]
- [[SpiceDB-Migration-Helm-to-Operator-Index|SpiceDB: Helm to Operator]]

## Repository Links

- **[Source Code](https://github.com/salekseev/helm-charts)** - Chart source and examples
- **[Releases](https://github.com/salekseev/helm-charts/releases)** - Release notes and downloads
- **[Actions](https://github.com/salekseev/helm-charts/actions)** - CI/CD status
- **[Helm Repository](https://salekseev.github.io/helm-charts/)** - Helm chart repository

## License

All charts in this repository are licensed under the Apache 2.0 License. See [LICENSE](https://github.com/salekseev/helm-charts/blob/master/LICENSE) for full details.

---

**Last Updated**: 2025-11-14 | **Charts**: 1 | **Total Installs**: See [Artifact Hub](https://artifacthub.io/packages/search?org=salekseev)
