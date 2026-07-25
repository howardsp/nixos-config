# hosts/avalanche/default.nix — Howard's second workstation
{ config, lib, pkgs, ... }:
{
  imports = [
    ./hardware.nix
  ];

  

  # ── Kernel ───────────────────────────────────────────────
  # Use the supported kernel selected by the pinned NixOS release.
  boot.kernelModules = [ "kvm-amd" "cpufreq_performance" ];


  features.ollama.enable = true;

  # ── Boot ─────────────────────────────────────────────────
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ── Performance: AMD-specific ────────────────────────────
  boot.kernelParams = [
    "zswap.enabled=1"
    "amd_pstate=active"
    "mitigations=off"
  ];
  powerManagement.cpuFreqGovernor = "performance";

  # ── Virtualisation ───────────────────────────────────────
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  networking.firewall.trustedInterfaces = [ "virbr0" ];

  
  # ── Firewall ─────────────────────────────────────────────
  # 8123  = Home Assistant UI (container, when features.homeassistant is on)
  # 24800 = Deskflow/Synergy software KVM
  # 54329 = TODO: document what listens here (opened TCP+UDP)
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 8123 24800 54329 ];
  networking.firewall.allowedUDPPorts = [ 24800 54329 ];
}
