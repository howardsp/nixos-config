# ╔══════════════════════════════════════════════════════════════╗
# ║  Howard's Nix Configuration — Linux & macOS                  ║
# ║                                                              ║
# ║  USAGE:                                                      ║
# ║    Linux:  sudo nixos-rebuild switch --flake .#<host>        ║
# ║    macOS:  sudo darwin-rebuild switch --flake .#<hostname>   ║
# ║    Update: nix flake update                                  ║
# ║    Clean:  sudo nix-collect-garbage -d                       ║
# ║    Diff:   nvd diff /nix/var/nix/profiles/system-*-link      ║
# ╚══════════════════════════════════════════════════════════════╝
{
  description = "Howard's cross-platform Nix configuration";

  inputs = {
    # ── Core ──────────────────────────────────────────────
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs2505.url = "github:nixos/nixpkgs/nixos-25.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    claude-desktop.url = "github:aaddrick/claude-desktop-debian/5c8191e82f8b7ed7814272c5d9b9e57e3c726f58";
    llm-agents.url = "github:numtide/llm-agents.nix";
    nix-flatpak.url = "github:gmodena/nix-flatpak";

    # ── Home Manager ──────────────────────────────────────
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # ── macOS ─────────────────────────────────────────────
    darwin = {
      url = "github:LnL7/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";
    homebrew-bundle = { url = "github:homebrew/homebrew-bundle"; flake = false; };
    homebrew-core   = { url = "github:homebrew/homebrew-core";   flake = false; };
    homebrew-cask   = { url = "github:homebrew/homebrew-cask";   flake = false; };
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, nixpkgs2505, home-manager, darwin,
              nix-homebrew, homebrew-bundle, homebrew-core, homebrew-cask, claude-desktop, llm-agents, nix-flatpak, ... }@inputs:
  let
    lib = import ./lib { inherit inputs nixpkgs nixpkgs-unstable nixpkgs2505 home-manager darwin
                                nix-homebrew homebrew-bundle homebrew-core homebrew-cask claude-desktop llm-agents nix-flatpak; };
  in {
    # ── NixOS Hosts ───────────────────────────────────────
    nixosConfigurations = {
      ruger       = lib.mkLinuxHost { host = "ruger"; };
      avalanche   = lib.mkLinuxHost { host = "avalanche"; };
      virtualnix  = lib.mkLinuxHost { host = "virtualnix"; };
    };

    # ── macOS Hosts ───────────────────────────────────────
    darwinConfigurations = {
      nixbookair = lib.mkDarwinHost { host = "nixbookair"; };
    };
  };
}
