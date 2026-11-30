{
  lib,
  buildDotnetModule,
  fetchFromGitHub,
  dotnetCorePackages,
  clang,
  zlib,
  icu,
  openssl,
}:

buildDotnetModule (finalAttrs: {
  pname = "octopus";
  version = "1.0.3003";

  src = fetchFromGitHub {
    owner = "AIDotNet";
    repo = "Octopus";
    rev = "v${finalAttrs.version}";
    hash = "sha256-ROH0ptrNEOaqyoWLj1797JVaeHSaZ6AsvXwdhj4766A=";
  };

  projectFile = "src/Octopus.App/Octopus.App.csproj";
  dotnet-sdk = dotnetCorePackages.sdk_10_0;

  nugetDeps = ./deps.json;

  # Enable NativeAOT for restore *and* build/publish. The key bit is that the
  # configure-phase `dotnet restore` must run with PublishAot=true, so the
  # NativeAOT runtime pack lands in project.assets.json (Octopus' csproj only
  # turns PublishAot on for Configuration==Release, and restore runs as Debug).
  dotnetFlags = [ "-p:PublishAot=true" ];

  executables = [
    "Octopus"
    "octopus-signal"
  ];

  # NativeAOT is inherently self-contained; this also stops buildDotnetModule's
  # fixup from wrapping the binaries with DOTNET_ROOT / dotnet-runtime (which
  # would otherwise drag the whole .NET runtime into the runtime closure).
  selfContainedBuild = true;

  # clang + zlib/icu/openssl are needed for the NativeAOT link step.
  nativeBuildInputs = [ clang ];

  buildInputs = [
    zlib
    icu
    openssl
  ];

  strictDeps = true;
  __structuredAttrs = true;

  meta = with lib; {
    description = "Cross-platform terminal & AI coding agent workbench";
    homepage = "https://github.com/AIDotNet/Octopus";
    license = licenses.mit;
    mainProgram = "Octopus";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
    maintainers = [ ];
  };
})