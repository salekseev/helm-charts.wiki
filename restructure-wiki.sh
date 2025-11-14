#!/bin/bash
set -e

WIKI_DIR="$HOME/src/github.com/salekseev/helm-charts.wiki"
cd "$WIKI_DIR"

echo "=== SpiceDB Helm Charts Wiki Restructure Script ==="
echo "This script will:"
echo "1. Rename 35 files with 'SpiceDB-' prefix"
echo "2. Replace Home.md with multi-chart version"
echo "3. Create SpiceDB-Home.md"
echo "4. Update ~200+ internal links"
echo "5. Clean up temporary files"
echo ""
echo "Current directory: $(pwd)"
echo ""

read -p "Continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
fi

echo ""
echo "=== Phase 1: Renaming Files ===" 

# Core documentation files
git mv Configuration-Presets.md SpiceDB-Configuration-Presets.md
git mv Quick-Start.md SpiceDB-Quick-Start.md
git mv Operations-Status-Script.md SpiceDB-Operations-Status-Script.md

# Production guides (7 files)
git mv Guides-Production-Index.md SpiceDB-Guides-Production-Index.md
git mv Guides-Production-Infrastructure.md SpiceDB-Guides-Production-Infrastructure.md
git mv Guides-Production-TLS-Certificates.md SpiceDB-Guides-Production-TLS-Certificates.md
git mv Guides-Production-PostgreSQL-Deployment.md SpiceDB-Guides-Production-PostgreSQL-Deployment.md
git mv Guides-Production-CockroachDB-Deployment.md SpiceDB-Guides-Production-CockroachDB-Deployment.md
git mv Guides-Production-High-Availability.md SpiceDB-Guides-Production-High-Availability.md

# Security guides (6 files)
git mv Guides-Security-Index.md SpiceDB-Guides-Security-Index.md
git mv Guides-Security-TLS-Configuration.md SpiceDB-Guides-Security-TLS-Configuration.md
git mv Guides-Security-Authentication.md SpiceDB-Guides-Security-Authentication.md
git mv Guides-Security-Network-Security.md SpiceDB-Guides-Security-Network-Security.md
git mv Guides-Security-Pod-Security.md SpiceDB-Guides-Security-Pod-Security.md
git mv Guides-Security-Compliance.md SpiceDB-Guides-Security-Compliance.md

# Troubleshooting guides (7 files)
git mv Guides-Troubleshooting-Index.md SpiceDB-Guides-Troubleshooting-Index.md
git mv Guides-Troubleshooting-Migration-Failures.md SpiceDB-Guides-Troubleshooting-Migration-Failures.md
git mv Guides-Troubleshooting-TLS-Errors.md SpiceDB-Guides-Troubleshooting-TLS-Errors.md
git mv Guides-Troubleshooting-Connection-Issues.md SpiceDB-Guides-Troubleshooting-Connection-Issues.md
git mv Guides-Troubleshooting-Performance-Issues.md SpiceDB-Guides-Troubleshooting-Performance-Issues.md
git mv Guides-Troubleshooting-Pod-Scheduling.md SpiceDB-Guides-Troubleshooting-Pod-Scheduling.md
git mv Guides-Troubleshooting-Diagnostic-Commands.md SpiceDB-Guides-Troubleshooting-Diagnostic-Commands.md
git mv Guides-Upgrading.md SpiceDB-Guides-Upgrading.md

# Migration guides (13 files)
git mv Migration-Operator-Comparison.md SpiceDB-Migration-Operator-Comparison.md
git mv Migration-Operator-to-Helm-Index.md SpiceDB-Migration-Operator-to-Helm-Index.md
git mv Migration-Operator-to-Helm-Prerequisites.md SpiceDB-Migration-Operator-to-Helm-Prerequisites.md
git mv Migration-Operator-to-Helm-Step-by-Step.md SpiceDB-Migration-Operator-to-Helm-Step-by-Step.md
git mv Migration-Operator-to-Helm-Configuration-Conversion.md SpiceDB-Migration-Operator-to-Helm-Configuration-Conversion.md
git mv Migration-Operator-to-Helm-Post-Migration.md SpiceDB-Migration-Operator-to-Helm-Post-Migration.md
git mv Migration-Operator-to-Helm-Troubleshooting.md SpiceDB-Migration-Operator-to-Helm-Troubleshooting.md
git mv Migration-Helm-to-Operator-Index.md SpiceDB-Migration-Helm-to-Operator-Index.md
git mv Migration-Helm-to-Operator-Prerequisites.md SpiceDB-Migration-Helm-to-Operator-Prerequisites.md
git mv Migration-Helm-to-Operator-Step-by-Step.md SpiceDB-Migration-Helm-to-Operator-Step-by-Step.md
git mv Migration-Helm-to-Operator-Configuration-Conversion.md SpiceDB-Migration-Helm-to-Operator-Configuration-Conversion.md
git mv Migration-Helm-to-Operator-Post-Migration.md SpiceDB-Migration-Helm-to-Operator-Post-Migration.md
git mv Migration-Helm-to-Operator-Troubleshooting.md SpiceDB-Migration-Helm-to-Operator-Troubleshooting.md

echo "✓ Files renamed (35 files)"

echo ""
echo "=== Phase 2: Updating Home Pages ==="

# Replace Home.md
if [ -f Home-NEW.md ]; then
    cp Home.md Home-OLD.md
    cp Home-NEW.md Home.md
    echo "✓ Home.md replaced (backup saved to Home-OLD.md)"
else
    echo "✗ Home-NEW.md not found!"
    exit 1
fi

# Create SpiceDB-Home.md
if [ -f SpiceDB-Home-NEW.md ]; then
    cp SpiceDB-Home-NEW.md SpiceDB-Home.md
    echo "✓ SpiceDB-Home.md created"
else
    echo "✗ SpiceDB-Home-NEW.md not found!"
    exit 1
fi

git add Home.md SpiceDB-Home.md

echo ""
echo "=== Phase 3: Updating Internal Links ==="
echo "Updating links in all SpiceDB-*.md files..."

# Update links in all SpiceDB pages
for file in SpiceDB-*.md; do
    if [ -f "$file" ]; then
        # Add SpiceDB- prefix to all internal wiki links
        sed -i 's/(\(Configuration-Presets\))/(SpiceDB-Configuration-Presets)/g' "$file"
        sed -i 's/(\(Quick-Start\))/(SpiceDB-Quick-Start)/g' "$file"
        sed -i 's/(\(Operations-Status-Script\))/(SpiceDB-Operations-Status-Script)/g' "$file"
        sed -i 's/(\(Guides-Production-Index\))/(SpiceDB-Guides-Production-Index)/g' "$file"
        sed -i 's/(\(Guides-Production-Infrastructure\))/(SpiceDB-Guides-Production-Infrastructure)/g' "$file"
        sed -i 's/(\(Guides-Production-TLS-Certificates\))/(SpiceDB-Guides-Production-TLS-Certificates)/g' "$file"
        sed -i 's/(\(Guides-Production-PostgreSQL-Deployment\))/(SpiceDB-Guides-Production-PostgreSQL-Deployment)/g' "$file"
        sed -i 's/(\(Guides-Production-CockroachDB-Deployment\))/(SpiceDB-Guides-Production-CockroachDB-Deployment)/g' "$file"
        sed -i 's/(\(Guides-Production-High-Availability\))/(SpiceDB-Guides-Production-High-Availability)/g' "$file"
        sed -i 's/(\(Guides-Security-Index\))/(SpiceDB-Guides-Security-Index)/g' "$file"
        sed -i 's/(\(Guides-Security-TLS-Configuration\))/(SpiceDB-Guides-Security-TLS-Configuration)/g' "$file"
        sed -i 's/(\(Guides-Security-Authentication\))/(SpiceDB-Guides-Security-Authentication)/g' "$file"
        sed -i 's/(\(Guides-Security-Network-Security\))/(SpiceDB-Guides-Security-Network-Security)/g' "$file"
        sed -i 's/(\(Guides-Security-Pod-Security\))/(SpiceDB-Guides-Security-Pod-Security)/g' "$file"
        sed -i 's/(\(Guides-Security-Compliance\))/(SpiceDB-Guides-Security-Compliance)/g' "$file"
        sed -i 's/(\(Guides-Troubleshooting-Index\))/(SpiceDB-Guides-Troubleshooting-Index)/g' "$file"
        sed -i 's/(\(Guides-Troubleshooting-Migration-Failures\))/(SpiceDB-Guides-Troubleshooting-Migration-Failures)/g' "$file"
        sed -i 's/(\(Guides-Troubleshooting-TLS-Errors\))/(SpiceDB-Guides-Troubleshooting-TLS-Errors)/g' "$file"
        sed -i 's/(\(Guides-Troubleshooting-Connection-Issues\))/(SpiceDB-Guides-Troubleshooting-Connection-Issues)/g' "$file"
        sed -i 's/(\(Guides-Troubleshooting-Performance-Issues\))/(SpiceDB-Guides-Troubleshooting-Performance-Issues)/g' "$file"
        sed -i 's/(\(Guides-Troubleshooting-Pod-Scheduling\))/(SpiceDB-Guides-Troubleshooting-Pod-Scheduling)/g' "$file"
        sed -i 's/(\(Guides-Troubleshooting-Diagnostic-Commands\))/(SpiceDB-Guides-Troubleshooting-Diagnostic-Commands)/g' "$file"
        sed -i 's/(\(Guides-Upgrading\))/(SpiceDB-Guides-Upgrading)/g' "$file"
        sed -i 's/(\(Migration-Operator-Comparison\))/(SpiceDB-Migration-Operator-Comparison)/g' "$file"
        sed -i 's/(\(Migration-Operator-to-Helm-Index\))/(SpiceDB-Migration-Operator-to-Helm-Index)/g' "$file"
        sed -i 's/(\(Migration-Operator-to-Helm-Prerequisites\))/(SpiceDB-Migration-Operator-to-Helm-Prerequisites)/g' "$file"
        sed -i 's/(\(Migration-Operator-to-Helm-Step-by-Step\))/(SpiceDB-Migration-Operator-to-Helm-Step-by-Step)/g' "$file"
        sed -i 's/(\(Migration-Operator-to-Helm-Configuration-Conversion\))/(SpiceDB-Migration-Operator-to-Helm-Configuration-Conversion)/g' "$file"
        sed -i 's/(\(Migration-Operator-to-Helm-Post-Migration\))/(SpiceDB-Migration-Operator-to-Helm-Post-Migration)/g' "$file"
        sed -i 's/(\(Migration-Operator-to-Helm-Troubleshooting\))/(SpiceDB-Migration-Operator-to-Helm-Troubleshooting)/g' "$file"
        sed -i 's/(\(Migration-Helm-to-Operator-Index\))/(SpiceDB-Migration-Helm-to-Operator-Index)/g' "$file"
        sed -i 's/(\(Migration-Helm-to-Operator-Prerequisites\))/(SpiceDB-Migration-Helm-to-Operator-Prerequisites)/g' "$file"
        sed -i 's/(\(Migration-Helm-to-Operator-Step-by-Step\))/(SpiceDB-Migration-Helm-to-Operator-Step-by-Step)/g' "$file"
        sed -i 's/(\(Migration-Helm-to-Operator-Configuration-Conversion\))/(SpiceDB-Migration-Helm-to-Operator-Configuration-Conversion)/g' "$file"
        sed -i 's/(\(Migration-Helm-to-Operator-Post-Migration\))/(SpiceDB-Migration-Helm-to-Operator-Post-Migration)/g' "$file"
        sed -i 's/(\(Migration-Helm-to-Operator-Troubleshooting\))/(SpiceDB-Migration-Helm-to-Operator-Troubleshooting)/g' "$file"
        
        git add "$file"
    fi
done

echo "✓ Internal links updated in all SpiceDB-*.md files"

echo ""
echo "=== Phase 4: Cleaning Up Temporary Files ==="

# Remove temporary/transformation files
TEMP_FILES=(
    "HOME-NEW.md"
    "Home-NEW.md"
    "SpiceDB-Home-NEW.md"
    "INDEX.md"
    "TRANSFORMATION-REPORT.md"
    "TRANSFORMATION_REPORT.md"
    "TRANSFORMATION_SUMMARY.md"
    "UPLOAD-CHECKLIST.md"
    "UPLOAD-INSTRUCTIONS.md"
)

for tempfile in "${TEMP_FILES[@]}"; do
    if [ -f "$tempfile" ]; then
        rm "$tempfile"
        echo "  ✓ Removed $tempfile"
    fi
done

echo ""
echo "=== Restructure Complete! ==="
echo ""
echo "Summary:"
echo "  - 35 files renamed with SpiceDB- prefix"
echo "  - Home.md replaced with multi-chart version"
echo "  - SpiceDB-Home.md created"
echo "  - ~200+ internal links updated"
echo "  - Temporary files cleaned up"
echo ""
echo "Next steps:"
echo "  1. Review changes: git status"
echo "  2. Test wiki locally if possible"
echo "  3. Commit: git commit -m 'docs: restructure wiki for multi-chart support'"
echo "  4. Push: git push origin master"
echo ""
