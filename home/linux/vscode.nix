# home/linux/vscode.nix — VS Code with extensions
{ pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    # VS Code 1.144.0 no longer ships @vscode/ripgrep/bin/rg; nixpkgs' `rm` fails.
    package = pkgs.vscode.overrideAttrs (old: {
      postPatch = builtins.replaceStrings
        [ "rm resources/app/node_modules/@vscode/ripgrep/bin/rg" ]
        [ "mkdir -p resources/app/node_modules/@vscode/ripgrep/bin; rm -f resources/app/node_modules/@vscode/ripgrep/bin/rg" ]
        old.postPatch;
    });
    profiles.default.extensions = with pkgs.vscode-extensions; [
      mkhl.direnv
      mattn.lisp
      redhat.java
      bbenoist.nix
      yzhang.markdown-all-in-one
      streetsidesoftware.code-spell-checker
    ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [];
  };
}
