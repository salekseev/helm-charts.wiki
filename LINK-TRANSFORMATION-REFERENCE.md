# Wiki Link Transformation Reference

Quick reference for updating internal wiki links during restructure.

## Common Link Patterns

### Core Documentation

| Old Link | New Link |
|----------|----------|
| `[[Quick Start]]` | `[[SpiceDB-Quick-Start]]` |
| `[[Configuration (Presets)]]` | `[[SpiceDB-Configuration-Presets]]` |
| `[[Status Script]]` | `[[SpiceDB-Operations-Status-Script]]` |

### Guide Index Pages

| Old Link | New Link |
|----------|----------|
| `[[Production Guide]]` | `[[SpiceDB-Guides-Production-Index]]` |
| `[[Security Guide]]` | `[[SpiceDB-Guides-Security-Index]]` |
| `[[Troubleshooting Guide]]` | `[[SpiceDB-Guides-Troubleshooting-Index]]` |
| `[[Upgrading]]` | `[[SpiceDB-Guides-Upgrading]]` |

### Production Guides

| Old Link | New Link |
|----------|----------|
| `[[Production Infrastructure]]` | `[[SpiceDB-Guides-Production-Infrastructure]]` |
| `[[High Availability]]` | `[[SpiceDB-Guides-Production-High-Availability]]` |
| `[[PostgreSQL Deployment]]` | `[[SpiceDB-Guides-Production-PostgreSQL-Deployment]]` |
| `[[CockroachDB Deployment]]` | `[[SpiceDB-Guides-Production-CockroachDB-Deployment]]` |
| `[[TLS Certificates]]` | `[[SpiceDB-Guides-Production-TLS-Certificates]]` |

### Security Guides

| Old Link | New Link |
|----------|----------|
| `[[Authentication]]` | `[[SpiceDB-Guides-Security-Authentication]]` |
| `[[TLS Configuration]]` | `[[SpiceDB-Guides-Security-TLS-Configuration]]` |
| `[[Network Security]]` | `[[SpiceDB-Guides-Security-Network-Security]]` |
| `[[Pod Security]]` | `[[SpiceDB-Guides-Security-Pod-Security]]` |
| `[[Compliance]]` | `[[SpiceDB-Guides-Security-Compliance]]` |

### Troubleshooting Guides

| Old Link | New Link |
|----------|----------|
| `[[Connection Issues]]` | `[[SpiceDB-Guides-Troubleshooting-Connection-Issues]]` |
| `[[TLS Errors]]` | `[[SpiceDB-Guides-Troubleshooting-TLS-Errors]]` |
| `[[Performance Issues]]` | `[[SpiceDB-Guides-Troubleshooting-Performance-Issues]]` |
| `[[Pod Scheduling]]` | `[[SpiceDB-Guides-Troubleshooting-Pod-Scheduling]]` |
| `[[Migration Failures]]` | `[[SpiceDB-Guides-Troubleshooting-Migration-Failures]]` |
| `[[Diagnostic Commands]]` | `[[SpiceDB-Guides-Troubleshooting-Diagnostic-Commands]]` |

### Migration Guides

| Old Link | New Link |
|----------|----------|
| `[[Operator Comparison]]` | `[[SpiceDB-Migration-Operator-Comparison]]` |
| `[[Operator to Helm Migration]]` | `[[SpiceDB-Migration-Operator-to-Helm-Index]]` |
| `[[Helm to Operator Migration]]` | `[[SpiceDB-Migration-Helm-to-Operator-Index]]` |

### Migration - Operator to Helm

| Old Link | New Link |
|----------|----------|
| `[[Prerequisites]]` (Op→Helm) | `[[SpiceDB-Migration-Operator-to-Helm-Prerequisites]]` |
| `[[Step-by-Step]]` (Op→Helm) | `[[SpiceDB-Migration-Operator-to-Helm-Step-by-Step]]` |
| `[[Configuration Conversion]]` (Op→Helm) | `[[SpiceDB-Migration-Operator-to-Helm-Configuration-Conversion]]` |
| `[[Post-Migration]]` (Op→Helm) | `[[SpiceDB-Migration-Operator-to-Helm-Post-Migration]]` |
| `[[Troubleshooting]]` (Op→Helm) | `[[SpiceDB-Migration-Operator-to-Helm-Troubleshooting]]` |

### Migration - Helm to Operator

| Old Link | New Link |
|----------|----------|
| `[[Prerequisites]]` (Helm→Op) | `[[SpiceDB-Migration-Helm-to-Operator-Prerequisites]]` |
| `[[Step-by-Step]]` (Helm→Op) | `[[SpiceDB-Migration-Helm-to-Operator-Step-by-Step]]` |
| `[[Configuration Conversion]]` (Helm→Op) | `[[SpiceDB-Migration-Helm-to-Operator-Configuration-Conversion]]` |
| `[[Post-Migration]]` (Helm→Op) | `[[SpiceDB-Migration-Helm-to-Operator-Post-Migration]]` |
| `[[Troubleshooting]]` (Helm→Op) | `[[SpiceDB-Migration-Helm-to-Operator-Troubleshooting]]` |

## Regex Patterns for Find/Replace

### Core Patterns

```regex
# Quick Start
\[\[Quick Start\]\]
→ [[SpiceDB-Quick-Start]]

# Configuration (Presets) - Handle parentheses
\[\[Configuration \(Presets\)\]\]
→ [[SpiceDB-Configuration-Presets]]

# Status Script
\[\[Status Script\]\]
→ [[SpiceDB-Operations-Status-Script]]
```

### Guide Index Patterns

```regex
# Production Guide
\[\[Production Guide\]\]
→ [[SpiceDB-Guides-Production-Index]]

# Security Guide
\[\[Security Guide\]\]
→ [[SpiceDB-Guides-Security-Index]]

# Troubleshooting Guide
\[\[Troubleshooting Guide\]\]
→ [[SpiceDB-Guides-Troubleshooting-Index]]

# Upgrading
\[\[Upgrading\]\]
→ [[SpiceDB-Guides-Upgrading]]
```

### Migration Patterns

```regex
# Operator Comparison
\[\[Operator Comparison\]\]
→ [[SpiceDB-Migration-Operator-Comparison]]

# Operator to Helm Migration
\[\[Operator to Helm Migration\]\]
→ [[SpiceDB-Migration-Operator-to-Helm-Index]]

# Helm to Operator Migration
\[\[Helm to Operator Migration\]\]
→ [[SpiceDB-Migration-Helm-to-Operator-Index]]
```

## Using Link Aliases

If you want to maintain readable link text while using the new page names, use aliases:

```markdown
# Original
[[Quick Start]]

# Option 1: Direct rename (shows full name)
[[SpiceDB-Quick-Start]]

# Option 2: Use alias (shows "Quick Start", links to new page)
[[Quick Start|SpiceDB-Quick-Start]]
```

### When to Use Aliases

**Use direct links** (Option 1) when:
- In navigation/index pages
- In tables of contents
- When chart context is important

**Use aliases** (Option 2) when:
- In body text where "SpiceDB-" prefix is redundant
- When maintaining existing link readability
- In cross-references within SpiceDB docs

## Automated Link Update Script

You can use this sed command pattern to batch update links:

```bash
# Example: Update "Quick Start" links
find . -name "SpiceDB-*.md" -type f -exec sed -i 's/\[\[Quick Start\]\]/[[SpiceDB-Quick-Start]]/g' {} +

# Example: Update "Production Guide" links
find . -name "SpiceDB-*.md" -type f -exec sed -i 's/\[\[Production Guide\]\]/[[SpiceDB-Guides-Production-Index]]/g' {} +

# Example: Update "Configuration (Presets)" links (escape parentheses)
find . -name "SpiceDB-*.md" -type f -exec sed -i 's/\[\[Configuration (Presets)\]\]/[[SpiceDB-Configuration-Presets]]/g' {} +
```

## Files Requiring Link Updates

All 35 renamed files will need their internal links updated:

### Core Documentation (3 files)
- `SpiceDB-Configuration-Presets.md`
- `SpiceDB-Quick-Start.md`
- `SpiceDB-Operations-Status-Script.md`

### Production Guides (7 files)
- `SpiceDB-Guides-Production-Index.md`
- `SpiceDB-Guides-Production-CockroachDB-Deployment.md`
- `SpiceDB-Guides-Production-High-Availability.md`
- `SpiceDB-Guides-Production-Infrastructure.md`
- `SpiceDB-Guides-Production-PostgreSQL-Deployment.md`
- `SpiceDB-Guides-Production-TLS-Certificates.md`
- `SpiceDB-Guides-Upgrading.md`

### Security Guides (6 files)
- `SpiceDB-Guides-Security-Index.md`
- `SpiceDB-Guides-Security-Authentication.md`
- `SpiceDB-Guides-Security-Compliance.md`
- `SpiceDB-Guides-Security-Network-Security.md`
- `SpiceDB-Guides-Security-Pod-Security.md`
- `SpiceDB-Guides-Security-TLS-Configuration.md`

### Troubleshooting Guides (8 files)
- `SpiceDB-Guides-Troubleshooting-Index.md`
- `SpiceDB-Guides-Troubleshooting-Connection-Issues.md`
- `SpiceDB-Guides-Troubleshooting-Diagnostic-Commands.md`
- `SpiceDB-Guides-Troubleshooting-Migration-Failures.md`
- `SpiceDB-Guides-Troubleshooting-Performance-Issues.md`
- `SpiceDB-Guides-Troubleshooting-Pod-Scheduling.md`
- `SpiceDB-Guides-Troubleshooting-TLS-Errors.md`

### Migration Guides (14 files)
- `SpiceDB-Migration-Operator-Comparison.md`
- `SpiceDB-Migration-Operator-to-Helm-Index.md`
- `SpiceDB-Migration-Operator-to-Helm-Prerequisites.md`
- `SpiceDB-Migration-Operator-to-Helm-Step-by-Step.md`
- `SpiceDB-Migration-Operator-to-Helm-Configuration-Conversion.md`
- `SpiceDB-Migration-Operator-to-Helm-Post-Migration.md`
- `SpiceDB-Migration-Operator-to-Helm-Troubleshooting.md`
- `SpiceDB-Migration-Helm-to-Operator-Index.md`
- `SpiceDB-Migration-Helm-to-Operator-Prerequisites.md`
- `SpiceDB-Migration-Helm-to-Operator-Step-by-Step.md`
- `SpiceDB-Migration-Helm-to-Operator-Configuration-Conversion.md`
- `SpiceDB-Migration-Helm-to-Operator-Post-Migration.md`
- `SpiceDB-Migration-Helm-to-Operator-Troubleshooting.md`

### New Files (2 files)
- `Home.md` (new multi-chart version)
- `SpiceDB-Home.md` (new SpiceDB hub)

## Verification Commands

After updating links, verify with:

```bash
# Find any remaining old-style links in renamed files
grep -r "\[\[.*\]\]" SpiceDB-*.md | grep -v "SpiceDB-"

# Check for broken link patterns
grep -r "\[\[SpiceDB-SpiceDB-" SpiceDB-*.md  # Double prefix

# List all wiki links in a file
grep -o "\[\[.*\]\]" SpiceDB-Home.md
```

## Notes

- GitHub Wiki links are case-sensitive
- Spaces in page names are converted to hyphens in URLs
- Link aliases format: `[[Display Text|Page-Name]]`
- External links (http/https) don't need updating
- Repository links (https://github.com/...) don't need updating
