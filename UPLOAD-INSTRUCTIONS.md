# Wiki Upload Instructions

This directory contains 42 wiki pages ready to upload to the GitHub wiki for the helm-charts repository.

## Prerequisites

1. The wiki must be initialized first by creating at least one page via the GitHub web interface
2. You need write access to the repository

## Method 1: Manual Upload via GitHub Web Interface

**Initial Setup (First Time Only):**
1. Go to https://github.com/salekseev/helm-charts/wiki
2. Click "Create the first page" button
3. Title: "Home"
4. Paste content from `Home.md`
5. Click "Save Page"

**Uploading Remaining Pages:**
1. Click "New Page" button
2. For each `.md` file in this directory:
   - Set page title to filename without `.md` (e.g., "Quick-Start" for Quick-Start.md)
   - Paste file content
   - Click "Save Page"

## Method 2: Git Clone and Push (Recommended)

**After creating the first page via web interface:**

```bash
# Clone the wiki repository
cd /tmp
git clone https://github.com/salekseev/helm-charts.wiki.git
cd helm-charts.wiki

# Copy all wiki pages
cp /tmp/helm-charts-wiki/*.md .

# Commit and push
git add *.md
git commit -m "docs: migrate comprehensive documentation to wiki

Migrated all user-facing documentation from repository to wiki:
- Home page with navigation
- Quick Start guide
- Configuration presets
- Production deployment guides (6 pages)
- Security guides (6 pages)  
- Troubleshooting guides (7 pages)
- Migration guides (13 pages)
- Operations and upgrading guides (2 pages)

Total: 42 wiki pages

This follows GitHub best practices for keeping repository READMEs concise
while providing comprehensive documentation in a dedicated wiki.
"

git push origin master
```

## Method 3: Automated Upload Script

```bash
# Run the upload script
cd /tmp/helm-charts-wiki
bash upload-wiki.sh
```

## Verification

After uploading, verify:
1. Navigate to https://github.com/salekseev/helm-charts/wiki
2. Check that Home page renders correctly
3. Test navigation links between pages
4. Verify sidebar shows all pages organized properly

## Wiki Structure

```
Home (navigation hub)
├── Quick-Start
├── Configuration-Presets
├── Guides/
│   ├── Production/ (6 pages)
│   ├── Security/ (6 pages)
│   ├── Troubleshooting/ (7 pages)
│   └── Upgrading
├── Migration/ (13 pages)
└── Operations/
    └── Status-Script
```

## File List

Total: 42 markdown files

### Core Pages (2)
- Home.md
- Quick-Start.md

### Configuration (1)
- Configuration-Presets.md

### Production Guides (6)
- Guides-Production-Index.md
- Guides-Production-Infrastructure.md
- Guides-Production-TLS-Certificates.md
- Guides-Production-PostgreSQL-Deployment.md
- Guides-Production-CockroachDB-Deployment.md
- Guides-Production-High-Availability.md

### Security Guides (6)
- Guides-Security-Index.md
- Guides-Security-TLS-Configuration.md
- Guides-Security-Authentication.md
- Guides-Security-Network-Security.md
- Guides-Security-Pod-Security.md
- Guides-Security-Compliance.md

### Troubleshooting Guides (7)
- Guides-Troubleshooting-Index.md
- Guides-Troubleshooting-Migration-Failures.md
- Guides-Troubleshooting-TLS-Errors.md
- Guides-Troubleshooting-Connection-Issues.md
- Guides-Troubleshooting-Performance-Issues.md
- Guides-Troubleshooting-Pod-Scheduling.md
- Guides-Troubleshooting-Diagnostic-Commands.md

### Migration Guides (13)
- Migration-Operator-Comparison.md
- Migration-Operator-to-Helm-Index.md
- Migration-Operator-to-Helm-Prerequisites.md
- Migration-Operator-to-Helm-Step-by-Step.md
- Migration-Operator-to-Helm-Configuration-Conversion.md
- Migration-Operator-to-Helm-Post-Migration.md
- Migration-Operator-to-Helm-Troubleshooting.md
- Migration-Helm-to-Operator-Index.md
- Migration-Helm-to-Operator-Prerequisites.md
- Migration-Helm-to-Operator-Step-by-Step.md
- Migration-Helm-to-Operator-Configuration-Conversion.md
- Migration-Helm-to-Operator-Post-Migration.md
- Migration-Helm-to-Operator-Troubleshooting.md

### Operations & Upgrading (2)
- Operations-Status-Script.md
- Guides-Upgrading.md

## Next Steps

After wiki is uploaded:
1. Update repository README.md with wiki links
2. Update CONTRIBUTING.md to reference wiki
3. Remove docs/ directory from repository (keep development/ docs)
4. Create PR with these changes
