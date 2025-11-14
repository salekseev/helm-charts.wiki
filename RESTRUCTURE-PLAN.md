# Wiki Restructure Plan - Multi-Chart Support

## Overview

This document outlines the plan to restructure the helm-charts wiki to support multiple charts instead of being SpiceDB-specific.

## Current State

**Total Files**: 41 markdown files
- All documentation is SpiceDB-specific
- No chart-specific prefixing
- Home.md serves as SpiceDB landing page
- No multi-chart navigation structure

## Proposed Structure

### 1. Main Landing Page (Home.md)

**Purpose**: Repository-level landing page for all charts

**Content**:
- Welcome to helm-charts repository
- List of available charts (currently: SpiceDB)
- Quick links to each chart's documentation
- Repository information and support links

### 2. Chart-Specific Home Pages

**Pattern**: `{ChartName}-Home.md`

**Current**:
- `SpiceDB-Home.md` - SpiceDB chart documentation hub

**Future Examples**:
- `PostgreSQL-Home.md` - PostgreSQL chart (if added)
- `Redis-Home.md` - Redis chart (if added)

### 3. Chart-Specific Documentation Pages

**Pattern**: `{ChartName}-{Category}-{Page}.md`

**All SpiceDB pages get "SpiceDB-" prefix**

## Renaming Strategy

### Pages to Rename (35 files)

#### Core Documentation (3 files)
| Current Name | New Name | Type |
|--------------|----------|------|
| `Configuration-Presets.md` | `SpiceDB-Configuration-Presets.md` | Core |
| `Quick-Start.md` | `SpiceDB-Quick-Start.md` | Core |
| `Operations-Status-Script.md` | `SpiceDB-Operations-Status-Script.md` | Core |

#### Production Guides (7 files)
| Current Name | New Name | Type |
|--------------|----------|------|
| `Guides-Production-Index.md` | `SpiceDB-Guides-Production-Index.md` | Guide Index |
| `Guides-Production-CockroachDB-Deployment.md` | `SpiceDB-Guides-Production-CockroachDB-Deployment.md` | Guide |
| `Guides-Production-High-Availability.md` | `SpiceDB-Guides-Production-High-Availability.md` | Guide |
| `Guides-Production-Infrastructure.md` | `SpiceDB-Guides-Production-Infrastructure.md` | Guide |
| `Guides-Production-PostgreSQL-Deployment.md` | `SpiceDB-Guides-Production-PostgreSQL-Deployment.md` | Guide |
| `Guides-Production-TLS-Certificates.md` | `SpiceDB-Guides-Production-TLS-Certificates.md` | Guide |
| `Guides-Upgrading.md` | `SpiceDB-Guides-Upgrading.md` | Guide |

#### Security Guides (6 files)
| Current Name | New Name | Type |
|--------------|----------|------|
| `Guides-Security-Index.md` | `SpiceDB-Guides-Security-Index.md` | Guide Index |
| `Guides-Security-Authentication.md` | `SpiceDB-Guides-Security-Authentication.md` | Guide |
| `Guides-Security-Compliance.md` | `SpiceDB-Guides-Security-Compliance.md` | Guide |
| `Guides-Security-Network-Security.md` | `SpiceDB-Guides-Security-Network-Security.md` | Guide |
| `Guides-Security-Pod-Security.md` | `SpiceDB-Guides-Security-Pod-Security.md` | Guide |
| `Guides-Security-TLS-Configuration.md` | `SpiceDB-Guides-Security-TLS-Configuration.md` | Guide |

#### Troubleshooting Guides (8 files)
| Current Name | New Name | Type |
|--------------|----------|------|
| `Guides-Troubleshooting-Index.md` | `SpiceDB-Guides-Troubleshooting-Index.md` | Guide Index |
| `Guides-Troubleshooting-Connection-Issues.md` | `SpiceDB-Guides-Troubleshooting-Connection-Issues.md` | Guide |
| `Guides-Troubleshooting-Diagnostic-Commands.md` | `SpiceDB-Guides-Troubleshooting-Diagnostic-Commands.md` | Guide |
| `Guides-Troubleshooting-Migration-Failures.md` | `SpiceDB-Guides-Troubleshooting-Migration-Failures.md` | Guide |
| `Guides-Troubleshooting-Performance-Issues.md` | `SpiceDB-Guides-Troubleshooting-Performance-Issues.md` | Guide |
| `Guides-Troubleshooting-Pod-Scheduling.md` | `SpiceDB-Guides-Troubleshooting-Pod-Scheduling.md` | Guide |
| `Guides-Troubleshooting-TLS-Errors.md` | `SpiceDB-Guides-Troubleshooting-TLS-Errors.md` | Guide |

#### Migration Guides (14 files)
| Current Name | New Name | Type |
|--------------|----------|------|
| `Migration-Operator-Comparison.md` | `SpiceDB-Migration-Operator-Comparison.md` | Migration |
| `Migration-Operator-to-Helm-Index.md` | `SpiceDB-Migration-Operator-to-Helm-Index.md` | Migration |
| `Migration-Operator-to-Helm-Prerequisites.md` | `SpiceDB-Migration-Operator-to-Helm-Prerequisites.md` | Migration |
| `Migration-Operator-to-Helm-Step-by-Step.md` | `SpiceDB-Migration-Operator-to-Helm-Step-by-Step.md` | Migration |
| `Migration-Operator-to-Helm-Configuration-Conversion.md` | `SpiceDB-Migration-Operator-to-Helm-Configuration-Conversion.md` | Migration |
| `Migration-Operator-to-Helm-Post-Migration.md` | `SpiceDB-Migration-Operator-to-Helm-Post-Migration.md` | Migration |
| `Migration-Operator-to-Helm-Troubleshooting.md` | `SpiceDB-Migration-Operator-to-Helm-Troubleshooting.md` | Migration |
| `Migration-Helm-to-Operator-Index.md` | `SpiceDB-Migration-Helm-to-Operator-Index.md` | Migration |
| `Migration-Helm-to-Operator-Prerequisites.md` | `SpiceDB-Migration-Helm-to-Operator-Prerequisites.md` | Migration |
| `Migration-Helm-to-Operator-Step-by-Step.md` | `SpiceDB-Migration-Helm-to-Operator-Step-by-Step.md` | Migration |
| `Migration-Helm-to-Operator-Configuration-Conversion.md` | `SpiceDB-Migration-Helm-to-Operator-Configuration-Conversion.md` | Migration |
| `Migration-Helm-to-Operator-Post-Migration.md` | `SpiceDB-Migration-Helm-to-Operator-Post-Migration.md` | Migration |
| `Migration-Helm-to-Operator-Troubleshooting.md` | `SpiceDB-Migration-Helm-to-Operator-Troubleshooting.md` | Migration |

### Pages to Keep Unchanged (6 files)

These are meta/documentation files that apply to the wiki itself:

- `Home.md` - Will be replaced with new multi-chart landing page
- `INDEX.md` - Migration documentation index (meta)
- `TRANSFORMATION-REPORT.md` - Migration transformation report (meta)
- `TRANSFORMATION_REPORT.md` - Duplicate transformation report (meta)
- `TRANSFORMATION_SUMMARY.md` - Migration transformation summary (meta)
- `UPLOAD-CHECKLIST.md` - Wiki upload checklist (meta)
- `UPLOAD-INSTRUCTIONS.md` - Wiki upload instructions (meta)

### New Files to Create (2 files)

- `Home.md` - New multi-chart landing page (replaces current)
- `SpiceDB-Home.md` - SpiceDB-specific documentation hub (based on current Home.md)

## Link Updates Required

All internal wiki links in the 35 renamed files will need to be updated to reflect the new naming:

### Link Pattern Changes

**Old Pattern**: `[[Page Name]]`
**New Pattern**: `[[SpiceDB-Page-Name]]`

### Common Link Transformations

| Old Link | New Link |
|----------|----------|
| `[[Quick Start]]` | `[[SpiceDB-Quick-Start]]` |
| `[[Configuration (Presets)]]` | `[[SpiceDB-Configuration-Presets]]` |
| `[[Production Guide]]` | `[[SpiceDB-Guides-Production-Index]]` |
| `[[Security Guide]]` | `[[SpiceDB-Guides-Security-Index]]` |
| `[[Troubleshooting Guide]]` | `[[SpiceDB-Guides-Troubleshooting-Index]]` |
| `[[Upgrading]]` | `[[SpiceDB-Guides-Upgrading]]` |
| `[[Operator Comparison]]` | `[[SpiceDB-Migration-Operator-Comparison]]` |
| `[[Operator to Helm Migration]]` | `[[SpiceDB-Migration-Operator-to-Helm-Index]]` |
| `[[Helm to Operator Migration]]` | `[[SpiceDB-Migration-Helm-to-Operator-Index]]` |
| `[[Status Script]]` | `[[SpiceDB-Operations-Status-Script]]` |

### Link Aliases to Maintain

GitHub Wiki supports display names for links:
- `[[Quick Start|SpiceDB-Quick-Start]]` - Shows "Quick Start" but links to "SpiceDB-Quick-Start"

This can be used to maintain readable link text while using the new namespaced page names.

## Implementation Steps

### Phase 1: Backup & Preparation
1. ✅ Create this restructure plan
2. Create backup of current wiki
3. Create new Home.md content
4. Create new SpiceDB-Home.md content

### Phase 2: File Operations (Git)
1. Rename all 35 SpiceDB-specific files with "SpiceDB-" prefix
2. Replace Home.md with new multi-chart landing page
3. Create SpiceDB-Home.md from old Home.md content

### Phase 3: Link Updates
1. Update all internal links in renamed files
2. Update navigation references in index pages
3. Verify all links work correctly

### Phase 4: Verification
1. Check all pages load correctly
2. Verify all links navigate properly
3. Test navigation from main Home.md to SpiceDB docs
4. Validate wiki structure in GitHub

### Phase 5: Documentation
1. Update repository README to reference new wiki structure
2. Update any external references
3. Add migration note for existing wiki users

## Git Commands for Renaming

```bash
cd ~/src/github.com/salekseev/helm-charts.wiki

# Core Documentation
git mv Configuration-Presets.md SpiceDB-Configuration-Presets.md
git mv Quick-Start.md SpiceDB-Quick-Start.md
git mv Operations-Status-Script.md SpiceDB-Operations-Status-Script.md

# Production Guides
git mv Guides-Production-Index.md SpiceDB-Guides-Production-Index.md
git mv Guides-Production-CockroachDB-Deployment.md SpiceDB-Guides-Production-CockroachDB-Deployment.md
git mv Guides-Production-High-Availability.md SpiceDB-Guides-Production-High-Availability.md
git mv Guides-Production-Infrastructure.md SpiceDB-Guides-Production-Infrastructure.md
git mv Guides-Production-PostgreSQL-Deployment.md SpiceDB-Guides-Production-PostgreSQL-Deployment.md
git mv Guides-Production-TLS-Certificates.md SpiceDB-Guides-Production-TLS-Certificates.md
git mv Guides-Upgrading.md SpiceDB-Guides-Upgrading.md

# Security Guides
git mv Guides-Security-Index.md SpiceDB-Guides-Security-Index.md
git mv Guides-Security-Authentication.md SpiceDB-Guides-Security-Authentication.md
git mv Guides-Security-Compliance.md SpiceDB-Guides-Security-Compliance.md
git mv Guides-Security-Network-Security.md SpiceDB-Guides-Security-Network-Security.md
git mv Guides-Security-Pod-Security.md SpiceDB-Guides-Security-Pod-Security.md
git mv Guides-Security-TLS-Configuration.md SpiceDB-Guides-Security-TLS-Configuration.md

# Troubleshooting Guides
git mv Guides-Troubleshooting-Index.md SpiceDB-Guides-Troubleshooting-Index.md
git mv Guides-Troubleshooting-Connection-Issues.md SpiceDB-Guides-Troubleshooting-Connection-Issues.md
git mv Guides-Troubleshooting-Diagnostic-Commands.md SpiceDB-Guides-Troubleshooting-Diagnostic-Commands.md
git mv Guides-Troubleshooting-Migration-Failures.md SpiceDB-Guides-Troubleshooting-Migration-Failures.md
git mv Guides-Troubleshooting-Performance-Issues.md SpiceDB-Guides-Troubleshooting-Performance-Issues.md
git mv Guides-Troubleshooting-Pod-Scheduling.md SpiceDB-Guides-Troubleshooting-Pod-Scheduling.md
git mv Guides-Troubleshooting-TLS-Errors.md SpiceDB-Guides-Troubleshooting-TLS-Errors.md

# Migration Guides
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

# Commit renames
git commit -m "refactor(wiki): add SpiceDB- prefix to all chart-specific pages"
```

## Future Chart Addition Example

When adding a new chart (e.g., "MyApp"):

1. Create `MyApp-Home.md` - Chart-specific landing page
2. Create `MyApp-Quick-Start.md` - Quick start guide
3. Create `MyApp-Configuration.md` - Configuration guide
4. Add chart to main `Home.md` available charts list
5. Follow naming pattern: `MyApp-{Category}-{Page}.md`

## Benefits of This Structure

1. **Scalability**: Easy to add new charts
2. **Clarity**: Clear chart ownership of documentation
3. **Navigation**: Main landing page provides clear entry points
4. **Consistency**: Predictable naming pattern
5. **Isolation**: Chart docs don't interfere with each other
6. **Backwards Compatible**: Links can use aliases for backward compatibility

## Backward Compatibility

To maintain backward compatibility with existing external links:

1. GitHub Wiki automatically creates redirects for renamed pages
2. Old URLs will redirect to new SpiceDB-prefixed pages
3. External links to `Quick-Start` will redirect to `SpiceDB-Quick-Start`
4. No broken links for existing users

## Estimated Effort

- **File Renaming**: ~5 minutes (git mv commands)
- **New Content Creation**: ~15 minutes (Home.md, SpiceDB-Home.md)
- **Link Updates**: ~45-60 minutes (35 files, ~200+ internal links)
- **Verification**: ~15 minutes
- **Total**: ~1.5-2 hours

## Success Criteria

- ✅ All files properly renamed with SpiceDB- prefix
- ✅ New Home.md serves as multi-chart landing page
- ✅ SpiceDB-Home.md provides SpiceDB-specific navigation
- ✅ All internal links updated and working
- ✅ No broken links in wiki
- ✅ Wiki structure supports future chart additions
- ✅ Backward compatibility maintained through redirects

## Notes

- This is a one-time restructuring effort
- Future charts follow the same pattern
- Meta-documentation files (TRANSFORMATION-*, UPLOAD-*, INDEX.md) remain unchanged
- Git preserves history through rename tracking
