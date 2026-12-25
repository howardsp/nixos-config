# hosts/avalanche/default.nix — Howard's second workstation
{ config, lib, pkgs, ... }:
{
  imports = [
    ./hardware.nix
  ];

  

  # ── Kernel ───────────────────────────────────────────────
  # linuxPackages_latest tracks the newest kernel in nixpkgs
  # (currently 7.2; 7.3 isn't packaged yet).
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelModules = [ "kvm-amd" "cpufreq_performance" ];


  features.ollama.enable = true;
  features.postgres.enable = true;

  # ── Boot ─────────────────────────────────────────────────
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ── Performance: AMD-specific ────────────────────────────
  boot.kernelParams = [
    "amd_pstate=active"
    # Disable DC IPS (idle power states) — works around random external
    # monitor blanking on Strix Halo / DCN 3.5 (Radeon 8060S).
    "amdgpu.dcdebugmask=0x800"
  ];
  powerManagement.cpuFreqGovernor = "performance";

  # ── Virtualisation ───────────────────────────────────────
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  networking.firewall.trustedInterfaces = [ "virbr0" ];

  
  # ── Remote Access ────────────────────────────────────────
  services.flatpak.packages = [ "com.rustdesk.RustDesk" ];

  # ── Firewall ─────────────────────────────────────────────
  # 8123 (Home Assistant) is opened by modules/linux/containers.nix when
  # features.homeassistant is on.
  # 24800 = Deskflow/Synergy software KVM
  # 54329 = TODO: document what listens here (opened TCP+UDP), or close it
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 24800 54329 ];
  networking.firewall.allowedUDPPorts = [ 24800 54329 ];
}
