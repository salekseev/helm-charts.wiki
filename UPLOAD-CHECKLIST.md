# Migration Documentation Upload Checklist

## Pre-Upload Verification

- [x] All 13 files created successfully
- [x] All internal links transformed to wiki format (129 transformations)
- [x] Zero unmatched links
- [x] MD040 compliance verified (all code fences have language tags)
- [x] MD056 compliance verified (all images have alt text)
- [x] Navigation structure preserved
- [x] Cross-references between guides working

## Files to Upload

### Operator Comparison (1 file)
- [ ] Migration-Operator-Comparison.md

### Operator-to-Helm Migration (6 files)
- [ ] Migration-Operator-to-Helm-Index.md
- [ ] Migration-Operator-to-Helm-Prerequisites.md
- [ ] Migration-Operator-to-Helm-Step-by-Step.md
- [ ] Migration-Operator-to-Helm-Configuration-Conversion.md
- [ ] Migration-Operator-to-Helm-Post-Migration.md
- [ ] Migration-Operator-to-Helm-Troubleshooting.md

### Helm-to-Operator Migration (6 files)
- [ ] Migration-Helm-to-Operator-Index.md
- [ ] Migration-Helm-to-Operator-Prerequisites.md
- [ ] Migration-Helm-to-Operator-Step-by-Step.md
- [ ] Migration-Helm-to-Operator-Configuration-Conversion.md
- [ ] Migration-Helm-to-Operator-Post-Migration.md
- [ ] Migration-Helm-to-Operator-Troubleshooting.md

## Upload Steps

1. Clone wiki repository:
   ```bash
   git clone https://github.com/salekseev/helm-charts.wiki.git
   cd helm-charts.wiki
   ```

2. Copy migration files:
   ```bash
   cp /tmp/wiki-migration/Migration-*.md .
   ```

3. Verify files:
   ```bash
   ls -lh Migration-*.md
   ```

4. Add to git:
   ```bash
   git add Migration-*.md
   ```

5. Commit:
   ```bash
   git commit -m "Add comprehensive migration documentation

   - Operator vs Helm comparison
   - Operator-to-Helm migration guide (6 pages)
   - Helm-to-Operator migration guide (6 pages)
   - All internal links transformed to wiki format
   - MD040 and MD056 compliant"
   ```

6. Push to wiki:
   ```bash
   git push origin master
   ```

## Post-Upload Verification

- [ ] Verify all pages load correctly on wiki
- [ ] Test navigation links between pages
- [ ] Verify cross-references to other wiki pages (Home, Production-Guide, etc.)
- [ ] Check code block rendering
- [ ] Test anchor links within pages
- [ ] Verify external links (GitHub, authzed.com) work

## Update Wiki Sidebar

Add migration section to `_Sidebar.md`:

```markdown
## Migration Guides

### Overview
- [[Migration-Operator-Comparison|Operator vs Helm Comparison]]

### Operator → Helm
- [[Migration-Operator-to-Helm-Index|Overview]]
- [[Migration-Operator-to-Helm-Prerequisites|Prerequisites]]
- [[Migration-Operator-to-Helm-Step-by-Step|Step-by-Step]]
- [[Migration-Operator-to-Helm-Configuration-Conversion|Configuration]]
- [[Migration-Operator-to-Helm-Post-Migration|Post-Migration]]
- [[Migration-Operator-to-Helm-Troubleshooting|Troubleshooting]]

### Helm → Operator
- [[Migration-Helm-to-Operator-Index|Overview]]
- [[Migration-Helm-to-Operator-Prerequisites|Prerequisites]]
- [[Migration-Helm-to-Operator-Step-by-Step|Step-by-Step]]
- [[Migration-Helm-to-Operator-Configuration-Conversion|Configuration]]
- [[Migration-Helm-to-Operator-Post-Migration|Post-Migration]]
- [[Migration-Helm-to-Operator-Troubleshooting|Troubleshooting]]
```

## Expected External References

Ensure these wiki pages exist or create them:
- [ ] Home (main wiki page)
- [ ] Production-Guide
- [ ] Security-Guide
- [ ] Troubleshooting-Index

## Common Issues

### Issue: Links show as plain text
**Cause**: Wiki page names don't match exactly
**Fix**: Ensure filenames match exactly (case-sensitive)

### Issue: 404 on cross-reference
**Cause**: Referenced wiki page doesn't exist yet
**Fix**: Create referenced pages or update links

### Issue: Code blocks not rendering
**Cause**: GitHub wiki uses different markdown parser
**Fix**: Verify triple backticks are on their own lines

## Success Criteria

Upload is successful when:
- All 13 pages are visible on wiki
- Navigation between pages works smoothly
- Code examples render correctly
- No broken links
- Sidebar navigation works
- All compliance checks pass

---

**Created**: 2025-11-14
**Files**: 13 migration documentation pages
**Size**: ~116 KB total
**Status**: Ready for upload
