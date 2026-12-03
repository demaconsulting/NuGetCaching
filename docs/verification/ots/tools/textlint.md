## TextLint Verification

This document provides the verification evidence for the `TextLint` OTS software item.

### Required Functionality

DemaConsulting.TextLint.Tool reports misspelled words in the files configured in `.textlint.yaml`, accepting
the technical terms of the configured dictionary.

### Verification Approach

TextLint is verified by its self-validation. The CI quality-checks job runs
`dotnet textlint --validate --results artifacts/textlint-self-validation.trx`, which exercises the built-in
test suite and records the results for ReqStream. The same job then runs `lint.ps1 -All`, which spell-checks
the repository and fails the build on any reported issue.

### Test Scenarios

#### TextLintTool_CheckCleanFile

**Scenario**: TextLint checks a correctly spelled file.

**Expected**: No issue is reported and the tool exits 0.

#### TextLintTool_CheckMisspelling

**Scenario**: TextLint checks a file with a misspelled word.

**Expected**: The misspelling is reported and the tool exits 1.

#### TextLintTool_CheckSettingsFile

**Scenario**: TextLint checks files selected by a settings file.

**Expected**: The settings file selects the files and words to check.

#### TextLintTool_CheckTechnicalTerms

**Scenario**: TextLint checks a file with technical terms.

**Expected**: Technical terms from the dictionary are accepted.

### Requirements Coverage

- **`Caching-OTS-TextLint-SpellCheck`**: TextLintTool_CheckCleanFile, TextLintTool_CheckMisspelling,
  TextLintTool_CheckSettingsFile, TextLintTool_CheckTechnicalTerms
