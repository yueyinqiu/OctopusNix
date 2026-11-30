# Runs Octopus inside the nix build sandbox — which has no nix-ld, no /usr/lib,
# and no /etc/fonts — and asserts it reaches Avalonia's X11 init.
#
# Reaching XOpenDisplay (rather than a "cannot open shared object"/loader error)
# proves the NativeAOT binary resolves all shared libraries purely through
# nix-store RPATHs / LD_LIBRARY_PATH, i.e. it does not depend on an FHS layout
# or nix-ld's fallback loader.
#
# Note: fontconfig's *default* config file is looked up under /etc/fonts, which a
# real NixOS provides (via the fonts.fontconfig module) but this bare sandbox
# does not — so a "Fontconfig error: Cannot load default config file" warning here
# is expected and harmless, and is not a failure condition.
{ runCommand, octopus }:

runCommand "octopus-clean-smoke"
  {
    nativeBuildInputs = [ octopus ];
  }
  ''
    set +e
    log=$(HOME="$TMPDIR" "${octopus}/bin/Octopus" 2>&1)
    echo "$log" >&2
    if echo "$log" | grep -qiE 'unable to load shared library|error while loading|cannot open shared object|No such file or directory'; then
      echo "FAIL: shared-library resolution error" >&2
      exit 1
    elif echo "$log" | grep -q 'XOpenDisplay failed'; then
      touch "$out"
    else
      echo "UNEXPECTED output" >&2
      exit 1
    fi
  ''