# OTS Software Verification

This section provides verification evidence for the OTS (Off-The-Shelf) software items used by the
DemaConsulting NuGet Caching library. OTS items are third-party components not developed in-house;
their requirements are defined in the OTS Software Requirements documents.

Each OTS item is verified according to its category:

- **Runtime OTS items** ship with the library and are verified by the library tests that exercise them
- **OTS tools** never ship and are verified by the evidence they produce in CI: their own
  self-validation results (where the tool supports `--validate`), FileAssert assertions on the
  files they produce, or, for a test framework, the test run itself

Each OTS item has a dedicated verification document in this section covering the required
functionality, the verification approach, named test scenarios, and a requirements coverage mapping.

## Runtime OTS Items

- NuGet (*nuget.md*) — NuGet client SDK and logging abstractions
- Polyfill (*polyfill.md*) — `Path.GetRelativePath` compatibility shim for netstandard2.0

## OTS Tools

The verification evidence of the OTS tools is in `ots/tools/`:

- ApiMark (*apimark.md*) — API documentation generator packed into the NuGet package
- BuildMark (*buildmark.md*) — build-notes documentation tool
- CanvasNet (*canvasnet.md*) — diagram and image rendering tool
- FileAssert (*fileassert.md*) — document assertion tool
- LintMark (*lintmark.md*) — Markdown lint and auto-fix tool
- Pandoc (*pandoc.md*) — Markdown-to-HTML conversion tool
- ReqStream (*reqstream.md*) — requirements traceability tool
- ReviewMark (*reviewmark.md*) — file review enforcement tool
- SarifMark (*sarifmark.md*) — SARIF report conversion tool
- SbomMark (*sbommark.md*) — package SBOM generation and checking tool
- SonarMark (*sonarmark.md*) — SonarCloud quality report tool
- SonarScanner (*sonarscanner.md*) — SonarCloud static analysis scanner
- SysML2Tools (*sysml2tools.md*) — architecture model validation and diagram rendering tool
- TextLint (*textlint.md*) — spell-checking tool
- VersionMark (*versionmark.md*) — tool-version documentation tool
- WeasyPrint (*weasyprint.md*) — HTML-to-PDF conversion tool
- WireMock.Net (*wiremock.md*) — HTTP mock server used by the tests to simulate NuGet feeds
- xUnit (*xunit.md*) — unit-testing framework
- YamlLint (*yamllint.md*) — YAML lint and auto-fix tool
