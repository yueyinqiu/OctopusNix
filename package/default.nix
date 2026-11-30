{
  lib,
  buildDotnetModule,
  fetchFromGitHub,
  dotnetCorePackages,
  clang,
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

  strictDeps = true;
  __structuredAttrs = true;

  dotnetFlags = [
    "-p:PublishAot=true"
    "-p:DebugType=None"
    "-p:DebugSymbols=false"
  ];

  executables = [
    "Octopus"
    "octopus-signal"
  ];

  selfContainedBuild = true;

  nativeBuildInputs = [ clang ];
  runtimeDeps = [ openssl ];

  meta = {
    description = "Cross-platform terminal & AI coding agent workbench";
    homepage = "https://github.com/AIDotNet/Octopus";
    license = lib.licenses.mit;
    mainProgram = "Octopus";
    maintainers = [ ];
  };
})