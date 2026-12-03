## YamlLint Verification

This document provides the verification evidence for the `YamlLint` OTS software item.

### Required Functionality

DemaConsulting.YamlLint.Tool reports YAML files that violate the rules configured in `.yamllint.yaml`, and
repairs fixable formatting problems in place.

### Verification Approach

YamlLint is verified by its self-validation. The CI quality-checks job runs
`dotnet yamllint --validate --results artifacts/yamllint-self-validation.trx`, which exercises the built-in
test suite and records the results for ReqStream. The same job then runs `lint.ps1 -All`, which lints every
YAML file of the repository and fails the build on any reported problem.

### Test Scenarios

#### YamlLintTool_LintDetectsProblems

**Scenario**: YamlLint lints a file with rule violations.

**Expected**: The problems are reported and the tool exits 1.

#### YamlLintTool_LintAcceptsCleanFile

**Scenario**: YamlLint lints a clean file.

**Expected**: Nothing is reported and the tool exits 0.

#### YamlLintTool_LintHonorsConfiguration

**Scenario**: YamlLint lints a file with a configuration file that changes rule levels.

**Expected**: The configured rule levels are applied.

#### YamlLintTool_FixRepairsProblems

**Scenario**: YamlLint runs with `--fix` on a file with fixable problems.

**Expected**: The file is repaired and then lints clean.

### Requirements Coverage

- **`Caching-OTS-YamlLint-Lint`**: YamlLintTool_LintDetectsProblems, YamlLintTool_LintAcceptsCleanFile,
  YamlLintTool_LintHonorsConfiguration
- **`Caching-OTS-YamlLint-Fix`**: YamlLintTool_FixRepairsProblems
