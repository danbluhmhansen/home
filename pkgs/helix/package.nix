# Helix, built from the helix-editor/helix flake with a patched set of
# tree-sitter grammars.
#
# The flake builds its grammars from the revisions pinned in `languages.toml`.
# The pinned Perl grammar (72a08a4) vendors its own copy of `bsearch`, which
# stopped compiling against glibc 2.44: in C23 mode glibc defines `bsearch` as
# a macro expanding to `_Generic`, so the vendored definition turns into
# `void *_Generic(...)` and fails to parse.
#
# tree-sitter-perl#220 fixed this upstream by renaming the vendored function
# to `tsp_bsearch`, but Helix still pins the pre-fix revision. Until that pin
# moves, drop the vendored copy and let the grammar use the libc
# implementation instead, the same way nixpkgs patches its own Helix package.
#
# Upstream reworked `grammars.nix` to use `tree-sitter.passthru.buildGrammar`
# and now exposes a first-class `grammarOverlays` hook, so patch the grammar
# there instead of rewriting upstream's `grammars.nix` as we did before.
#
# The workaround is applied to the grammar build, not to a copy of the Helix
# sources, so evaluating this configuration for a foreign platform does not
# need to build anything.
{helixPackage, ...}: let
  # Applied to every grammar; only the Perl grammar vendors its own `bsearch`.
  #
  # `grep` for the vendored definition rather than for the file: once upstream
  # renames it to `tsp_bsearch`, the file is still there but the clash with
  # glibc is gone, and the build has to fail so this workaround gets removed.
  bsearchOverlay = final: prev: {
    perl = prev.perl.overrideAttrs {
      postPatch = ''
        if ! grep -q 'void \*bsearch(' src/bsearch.c 2>/dev/null; then
          echo "helix: the pinned Perl grammar no longer vendors its own bsearch." >&2
          echo "helix: the glibc 2.44 workaround in pkgs/helix/package.nix is obsolete." >&2
          echo "helix: Remove it once Helix pins a fixed tree-sitter-perl revision." >&2
          exit 1
        fi

        rm src/bsearch.c
        substituteInPlace src/tsp_unicode.h \
          --replace-fail '#include "bsearch.c"' ""
      '';
    };
  };
in
  helixPackage.override {grammarOverlays = [bsearchOverlay];}
