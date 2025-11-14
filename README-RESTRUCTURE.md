# Wiki Restructure - Action Required

## Issues Found

### 1. Broken Links (106 total, 29.8% of all links)

The wiki has **106 broken internal links** due to naming mismatches. See `LINK-ANALYSIS.md` for full details.

**Most common issues:**
- `[[Quick Start]]` should be `[[Quick-Start]]`
- `[[Production Guide]]` should be `[[Guides-Production-Index]]`
- `[[Troubleshooting]]` should be `[[Guides-Troubleshooting-Index]]`
- `[[Security Guide]]` should be `[[Guides-Security-Index]]`

### 2. Multi-Chart Repository Structure Missing

This wiki is currently SpiceDB-specific, but the repository (`salekseev/helm-charts`) is designed to host multiple Helm charts. The wiki needs namespacing to support future charts.

## Solution: Automated Restructure

I've created an automated script that will:

1. ✅ **Rename 35 files** with `SpiceDB-` prefix
2. ✅ **Replace Home.md** with multi-chart landing page
3. ✅ **Create SpiceDB-Home.md** as SpiceDB documentation hub
4. ✅ **Update ~200+ internal links** automatically
5. ✅ **Clean up temporary files**

## Files Created for Review

| File | Purpose |
|------|---------|
| **LINK-ANALYSIS.md** | Detailed analysis of 106 broken links |
| **RESTRUCTURE-PLAN.md** | Complete implementation plan (14 KB) |
| **RESTRUCTURE-SUMMARY.md** | Executive summary of changes |
| **LINK-TRANSFORMATION-REFERENCE.md** | Link update patterns and reference |
| **Home-NEW.md** | New multi-chart landing page |
| **SpiceDB-Home-NEW.md** | SpiceDB documentation hub |
| **restructure-wiki.sh** | 🔧 **Automated execution script** |

## Execution Steps

### Option 1: Automated (Recommended)

```bash
cd ~/src/github.com/salekseev/helm-charts.wiki

# Review the planning documents first
cat RESTRUCTURE-SUMMARY.md
cat LINK-ANALYSIS.md

# Execute the restructure
./restructure-wiki.sh

# Review changes
git status
git diff

# Commit and push
git commit -m "docs: restructure wiki for multi-chart support

- Renamed 35 files with SpiceDB- prefix for chart namespacing
- Replaced Home.md with multi-chart repository landing page
- Created SpiceDB-Home.md as SpiceDB documentation hub
- Updated ~200+ internal links to new page names
- Fixed 106 broken links
- Cleaned up temporary transformation files

This restructure allows the wiki to support multiple Helm charts
while maintaining clear organization and preventing namespace conflicts.
"

git push origin master
```

### Option 2: Manual

If you prefer to review each change:

1. **Review planning docs** in the wiki directory
2. **Execute Phase 1**: Rename files (use git mv commands from RESTRUCTURE-PLAN.md)
3. **Execute Phase 2**: Replace Home.md, create SpiceDB-Home.md
4. **Execute Phase 3**: Update links using LINK-TRANSFORMATION-REFERENCE.md
5. **Execute Phase 4**: Clean up temp files

## Before & After Structure

### Before (Current)
```
Home.md (SpiceDB-specific, no chart namespacing)
├── Quick-Start.md
├── Configuration-Presets.md
├── Guides-Production-Index.md
├── Guides-Security-Index.md
├── Guides-Troubleshooting-Index.md
├── Migration-Operator-Comparison.md
└── ... (35 SpiceDB files total)
```

### After (Proposed)
```
Home.md (Multi-chart repository landing page)
├── SpiceDB-Home.md (SpiceDB documentation hub)
    ├── SpiceDB-Quick-Start.md
    ├── SpiceDB-Configuration-Presets.md
    ├── SpiceDB-Guides-Production-Index.md
    ├── SpiceDB-Guides-Security-Index.md
    ├── SpiceDB-Guides-Troubleshooting-Index.md
    ├── SpiceDB-Migration-Operator-Comparison.md
    └── ... (35 SpiceDB files with prefix)
└── [Future: PostgreSQL-Home.md, Redis-Home.md, etc.]
```

## Benefits

1. **Fixes 106 broken links** automatically
2. **Enables multi-chart support** for future charts
3. **Clear namespacing** prevents conflicts
4. **Scalable structure** - easy to add new charts
5. **Better organization** - chart-specific documentation hubs

## Impact

- **Files renamed**: 35
- **Links updated**: ~200+
- **Broken links fixed**: 106
- **Estimated execution time**: ~2 minutes (automated)
- **Manual review time**: ~15 minutes

## Rollback Plan

If needed, rollback is simple:

```bash
cd ~/src/github.com/salekseev/helm-charts.wiki
git reset --hard HEAD^
git push -f origin master
```

Or restore from the backup:
- `Home-OLD.md` contains the original Home.md

## Next Steps

1. **Review** the planning documents (RESTRUCTURE-SUMMARY.md, LINK-ANALYSIS.md)
2. **Execute** the restructure script: `./restructure-wiki.sh`
3. **Verify** changes with `git status` and `git diff`
4. **Commit** and push to wiki repository
5. **Test** wiki on GitHub to ensure all links work

## Questions?

- **Full implementation plan**: See `RESTRUCTURE-PLAN.md`
- **Link issues details**: See `LINK-ANALYSIS.md`
- **Link transformation patterns**: See `LINK-TRANSFORMATION-REFERENCE.md`
- **Executive summary**: See `RESTRUCTURE-SUMMARY.md`

---

**Ready to proceed?** Run `./restructure-wiki.sh` when ready!
