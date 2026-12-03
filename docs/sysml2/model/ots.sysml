package OtsDependencies {
    private import SoftwareItemMetadata::*;

    doc /* Off-the-shelf (OTS) runtime dependencies built into and shipped with NuGet Caching. */

    part def NuGet {
        doc /* OTS: NuGet client SDK (NuGet.Protocol, NuGet.Configuration, and NuGet.Credentials). */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/nuget.md");
            verificationFiles = ("docs/verification/ots/nuget.md");
            requirementFiles = ("docs/reqstream/ots/nuget.yaml");
        }
    }

    part def LoggingAbstractions {
        doc /* OTS: Microsoft.Extensions.Logging.Abstractions, the ILogger contract accepted in NuGetCacheOptions. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/nuget.md");
            verificationFiles = ("docs/verification/ots/nuget.md");
            requirementFiles = ("docs/reqstream/ots/nuget.yaml");
        }
    }

    part def Polyfill {
        doc /* OTS: Polyfill compatibility shim (e.g. Path.GetRelativePath for netstandard2.0), compiled into the library. */

        metadata info : SoftwareInfo {
            designFiles = ("docs/design/ots/polyfill.md");
            verificationFiles = ("docs/verification/ots/polyfill.md");
            requirementFiles = ("docs/reqstream/ots/polyfill.yaml");
        }
    }
}