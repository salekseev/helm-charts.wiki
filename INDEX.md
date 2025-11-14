# Migration Documentation - Wiki Files Index

This directory contains all migration documentation files transformed for GitHub wiki format.

## Quick Links

### Main Comparison
- **[Migration-Operator-Comparison.md](Migration-Operator-Comparison.md)** - Comprehensive comparison of Operator vs Helm approaches

### Operator → Helm Migration
1. **[Migration-Operator-to-Helm-Index.md](Migration-Operator-to-Helm-Index.md)** - Overview and introduction
2. **[Migration-Operator-to-Helm-Prerequisites.md](Migration-Operator-to-Helm-Prerequisites.md)** - Pre-migration checklist
3. **[Migration-Operator-to-Helm-Step-by-Step.md](Migration-Operator-to-Helm-Step-by-Step.md)** - Migration procedure
4. **[Migration-Operator-to-Helm-Configuration-Conversion.md](Migration-Operator-to-Helm-Configuration-Conversion.md)** - Config mapping
5. **[Migration-Operator-to-Helm-Post-Migration.md](Migration-Operator-to-Helm-Post-Migration.md)** - Post-migration steps
6. **[Migration-Operator-to-Helm-Troubleshooting.md](Migration-Operator-to-Helm-Troubleshooting.md)** - Common issues

### Helm → Operator Migration
1. **[Migration-Helm-to-Operator-Index.md](Migration-Helm-to-Operator-Index.md)** - Overview and introduction
2. **[Migration-Helm-to-Operator-Prerequisites.md](Migration-Helm-to-Operator-Prerequisites.md)** - Pre-migration checklist
3. **[Migration-Helm-to-Operator-Step-by-Step.md](Migration-Helm-to-Operator-Step-by-Step.md)** - Migration procedure
4. **[Migration-Helm-to-Operator-Configuration-Conversion.md](Migration-Helm-to-Operator-Configuration-Conversion.md)** - Config mapping
5. **[Migration-Helm-to-Operator-Post-Migration.md](Migration-Helm-to-Operator-Post-Migration.md)** - Post-migration steps
6. **[Migration-Helm-to-Operator-Troubleshooting.md](Migration-Helm-to-Operator-Troubleshooting.md)** - Common issues

## Files Summary

| File | Size | Links | Description |
|------|------|-------|-------------|
| Migration-Operator-Comparison.md | 22.3 KB | 4 | Feature comparison matrix |
| Migration-Operator-to-Helm-Index.md | 6.0 KB | 10 | Op→Helm overview |
| Migration-Operator-to-Helm-Prerequisites.md | 4.9 KB | 12 | Op→Helm prerequisites |
| Migration-Operator-to-Helm-Step-by-Step.md | 8.9 KB | 15 | Op→Helm procedure |
| Migration-Operator-to-Helm-Configuration-Conversion.md | 7.0 KB | 12 | Op→Helm config |
| Migration-Operator-to-Helm-Post-Migration.md | 7.7 KB | 11 | Op→Helm post-steps |
| Migration-Operator-to-Helm-Troubleshooting.md | 8.1 KB | 12 | Op→Helm issues |
| Migration-Helm-to-Operator-Index.md | 4.2 KB | 13 | Helm→Op overview |
| Migration-Helm-to-Operator-Prerequisites.md | 6.6 KB | 6 | Helm→Op prerequisites |
| Migration-Helm-to-Operator-Step-by-Step.md | 12.4 KB | 9 | Helm→Op procedure |
| Migration-Helm-to-Operator-Configuration-Conversion.md | 9.4 KB | 6 | Helm→Op config |
| Migration-Helm-to-Operator-Post-Migration.md | 9.0 KB | 10 | Helm→Op post-steps |
| Migration-Helm-to-Operator-Troubleshooting.md | 9.9 KB | 9 | Helm→Op issues |

**Total**: 13 files, ~116 KB, 129 transformed links

## Transformation Details

All files have been processed with:
- ✅ Internal links converted to wiki format
- ✅ MD040 compliance (code fence languages)
- ✅ MD056 compliance (image alt text)
- ✅ Navigation structure preserved
- ✅ Cross-references maintained

See [TRANSFORMATION-REPORT.md](TRANSFORMATION-REPORT.md) for detailed transformation report.

## Upload to Wiki

To upload these files to GitHub wiki:

```bash
# Clone wiki repo
git clone https://github.com/salekseev/helm-charts.wiki.git
cd helm-charts.wiki

# Copy migration files
cp /tmp/wiki-migration/Migration-*.md .

# Commit and push
git add Migration-*.md
git commit -m "Add migration documentation"
git push
```

## Tools

- **[transform_docs.py](transform_docs.py)** - Python transformation script
- **[TRANSFORMATION-REPORT.md](TRANSFORMATION-REPORT.md)** - Detailed report

## Verification

All transformations verified:
- Zero unmatched links
- All code blocks have language tags
- All images have alt text
- Navigation between pages works correctly
