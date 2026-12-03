## LintMark Verification

This document provides the verification evidence for the `LintMark` OTS software item.

### Required Functionality

DemaConsulting.LintMark reports Markdown files that violate the rules configured in `.lintmark.yaml`, and
rewrites fixable formatting problems in place.

### Verification Approach

LintMark is verified by its self-validation. The CI quality-checks job runs
`dotnet lintmark --validate --results artifacts/lintmark-self-validation.trx`, which exercises the built-in
test suite and records the results for ReqStream. The same job then runs `lint.ps1 -All`, which lints every
Markdown file of the repository and fails the build on any finding.

### Test Scenarios

#### LintMark_CleanFileNoFindings

**Scenario**: LintMark lints a clean Markdown file.

**Expected**: No finding is reported and the tool exits 0.

#### LintMark_ViolationsReported

**Scenario**: LintMark lints a Markdown file with rule violations.

**Expected**: The violations are reported and the tool exits 1.

#### LintMark_ConfigurationHonored

**Scenario**: LintMark lints a file with a configuration file that changes the rules.

**Expected**: The configured rules are applied.

#### LintMark_FixRewritesToCanonicalForm

**Scenario**: LintMark runs in fix mode on a file with fixable problems.

**Expected**: The file is rewritten to the canonical form.

### Requirements Coverage

- **`Caching-OTS-LintMark-Lint`**: LintMark_CleanFileNoFindings, LintMark_ViolationsReported,
  LintMark_ConfigurationHonored
- **`Caching-OTS-LintMark-Fix`**: LintMark_FixRewritesToCanonicalForm
