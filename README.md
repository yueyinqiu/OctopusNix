# OctopusNix

Nix packaging for [Octopus](https://github.com/AIDotNet/Octopus) — a cross-platform terminal & AI coding agent workbench.

## Adding as a flake input

```nix
{
  inputs = {
    octopus.url = "github:yueyinqiu/OctopusNix";
  };
}
```

> To avoid building from source, you can use the `yueyinqiu` Cachix binary cache:
>
> ```nix
> {
>   nix.settings.extra-substituters = [
>     "https://yueyinqiu.cachix.org"
>   ];
>   nix.settings.extra-trusted-public-keys = [
>     "yueyinqiu.cachix.org-1:iooLFYpS7e6KAU4+QM5Zoj6Tq76jRGo+kjeAbu8JxAc="
>   ];
> }
> ```

## Packages

One package is exposed:

```nix
octopus.packages.${system}.octopus
```

- `octopus` — the Octopus desktop app (`Octopus`) together with the `octopus-signal` IPC forwarder, both built with NativeAOT.

Or try it directly from the CLI:

```console
$ nix shell github:yueyinqiu/OctopusNix#octopus
```

---

All documentation and `description` fields in this repository are AI-generated.