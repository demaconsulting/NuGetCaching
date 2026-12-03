## CanvasNet Verification

This document provides the verification evidence for the `CanvasNet` OTS software item.

### Required Functionality

DemaConsulting.CanvasNet.Tool renders the diagram blocks of the Markdown documents through its Pandoc filter,
renders the hero image to PNG, and compares two images.

### Verification Approach

CanvasNet is verified by its self-validation. The CI build-docs job runs
`dotnet canvasnet --validate --results artifacts/canvasnet-self-validation.trx` before the first document is
compiled, which exercises the built-in test suite and records the results for ReqStream. Every Pandoc step of
the job then runs the CanvasNet filter, and FileAssert checks each generated document.

### Test Scenarios

#### CanvasNetTool_PandocFilter

**Scenario**: CanvasNet runs as a Pandoc filter on a document with diagram blocks.

**Expected**: The diagram blocks are rendered into the document.

#### CanvasNetTool_RenderMermaid

**Scenario**: CanvasNet renders a Mermaid diagram.

**Expected**: The diagram is drawn without error.

#### CanvasNetTool_RenderSvg

**Scenario**: CanvasNet renders a drawing to SVG.

**Expected**: A well-formed SVG is written.

#### CanvasNetTool_RenderPng

**Scenario**: CanvasNet renders an SVG drawing to PNG.

**Expected**: A PNG of the requested size is written.

#### CanvasNetTool_Compare

**Scenario**: CanvasNet compares two images against thresholds.

**Expected**: The comparison result honors the thresholds.

### Requirements Coverage

- **`Caching-OTS-CanvasNet-PandocFilter`**: CanvasNetTool_PandocFilter, CanvasNetTool_RenderMermaid,
  CanvasNetTool_RenderSvg
- **`Caching-OTS-CanvasNet-Render`**: CanvasNetTool_RenderPng, CanvasNetTool_Compare
