# lib/default.nix — Host builder functions
#
# These two functions (mkLinuxHost and mkDarwinHost) are the only
# abstraction layer. Everything else is plain modules.
{ inputs, nixpkgs, nixpkgs2505, nixpkgs-unstable, home-manager, darwin,
  nix-homebrew, homebrew-bundle, homebrew-core, homebrew-cask, claude-desktop, llm-agents, nix-flatpak, ... }:
let
  # Build an unstable overlay so modules can use pkgs-unstable
  mkUnstable = system: import nixpkgs-unstable {
    inherit system;
    config.allowUnfree = true;
  };

  mk2505 = system: import nixpkgs2505 {
    inherit system;
    config.allowUnfree = true;
  };

  # Shared specialArgs passed to every module
  mkSpecialArgs = { host, username, fullname, system }: {
    inherit host username fullname;
    pkgs-unstable = mkUnstable system;
    pkgs-llm-agents = llm-agents.packages.${system};
    pkgs-2505 = mk2505 system;
  };

  # Shared Home Manager settings
  mkHomeManager = { host, username, fullname, system, isDarwin ? false }: {
    home-manager.useUserPackages = true;
    home-manager.useGlobalPkgs = true;
    home-manager.users.${username} = import ../home/${if isDarwin then "darwin" else "linux"} ;
    home-manager.extraSpecialArgs = mkSpecialArgs { inherit host username fullname system; };
  };
in {
  # ── NixOS Host Builder ────────────────────────────────────
  mkLinuxHost = {
    host,
    username ? "howardsp",
    fullname ? "Howard Spector",
    system   ? "x86_64-linux",
  }: nixpkgs.lib.nixosSystem {
    inherit system;
    specialArgs = mkSpecialArgs { inherit host username fullname system; };
    modules = [
      # Allow unfree
      { nixpkgs.config.allowUnfree = true; }
      # libsoup 2.x is EOL with known CVEs; still required by a GTK app in
      # this closure (`nix why-depends` to identify). Re-check on each update
      # and drop the exception as soon as nothing pulls it in.
      { nixpkgs.config.permittedInsecurePackages = [
          "libsoup-2.74.3"
          # GHSA-v7p5-939x-236r (QCOW2 metadata corruption -> host file
          # exfiltration). Pulled in via libvirt; only matters if running
          # untrusted guest images under cloud-hypervisor. Drop once nixpkgs
          # ships a fixed version.
          "cloud-hypervisor-53.1"
        ];
      }
      

      # Host-specific config (imports hardware + toggles)
      ../hosts/${host}

      # Shared system modules
      ../modules/common
      ../modules/linux

      # Overlays (see ../overlays/)
      ] ++ (import ../overlays { inherit claude-desktop; }) ++ [

      # Flatpak declarative package management
      nix-flatpak.nixosModules.nix-flatpak

      # Home Manager as NixOS module
      home-manager.nixosModules.home-manager
      (mkHomeManager { inherit host username fullname system; })
    ];
  };

  # ── Darwin Host Builder ───────────────────────────────────
  mkDarwinHost = {
    host,
    username ? "howardsp",
    fullname ? "Howard Spector",
    system   ? "aarch64-darwin",
  }: darwin.lib.darwinSystem {
    inherit system;
    specialArgs = mkSpecialArgs { inherit host username fullname system; };
    modules = [
      # Allow unfree
      { nixpkgs.config.allowUnfree = true; }

      # Host-specific config
      ../hosts/${host}

      # Shared system modules
      ../modules/common
      ../modules/darwin

      # Home Manager as Darwin module
      home-manager.darwinModules.home-manager
      (mkHomeManager { inherit host username fullname system; isDarwin = true; })

      # Homebrew integration
      nix-homebrew.darwinModules.nix-homebrew
      {
        nix-homebrew = {
          enable = true;
          user = username;
          taps = {
            "homebrew/homebrew-core"   = homebrew-core;
            "homebrew/homebrew-cask"   = homebrew-cask;
            "homebrew/homebrew-bundle" = homebrew-bundle;
          };
          mutableTaps = false;
          autoMigrate = true;
        };
      }
    ];
  };
}
