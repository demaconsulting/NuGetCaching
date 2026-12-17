# OTS Integration Design

This section describes how the DemaConsulting NuGet Caching library integrates each
Off-The-Shelf (OTS) item. OTS items are third-party components that are not developed in-house.
Each item has its own design document in this section covering its purpose, the features used,
and the integration pattern.

## Runtime OTS Items

Runtime OTS items are built into the library and ship with it. They are parts of the system in
`docs/sysml2/model/ots.sysml`, and each unit that uses one declares a dependency on it:

- NuGet (*nuget.md*) — NuGet client SDK (`NuGet.Protocol`, `NuGet.Configuration`, and
  `NuGet.Credentials`) and `Microsoft.Extensions.Logging.Abstractions`, used at run time
- Polyfill (*polyfill.md*) — compile-time source generator whose output is built into the library

## OTS Tools

OTS tools build, test, document, and check the library but never ship. They are parts of the
`Toolchain` in `docs/sysml2/model/tools.sysml`, and their design documents are in `ots/tools/`:

![OTS Tools](ToolchainView.svg)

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
The requirements for each OTS item are in the OTS Software Requirements documents, and the
verification evidence is in the OTS Software Verification documents.
