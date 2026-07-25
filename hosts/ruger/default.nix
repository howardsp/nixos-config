# hosts/ruger/default.nix — Howard's primary workstation (AMD)
{ config, lib, pkgs, ... }:
{
  imports = [
    ./hardware.nix
  ];

  # ── Feature Toggles ──────────────────────────────────────
  features.qemu.enable = true;
  features.citrix.enable = false;
  features.ollama.enable = true;

  # ── Kernel ───────────────────────────────────────────────
  # Use the supported kernel selected by the pinned NixOS release.
  boot.kernelModules = [ "kvm-amd" "cpufreq_performance" ];

  # ── Boot ─────────────────────────────────────────────────
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ── Performance: AMD-specific ────────────────────────────
  boot.kernelParams = [
    "zswap.enabled=1"
    "amd_pstate=active"
    "mitigations=off"         # max perf, disable Spectre/Meltdown mitigations
  ];
  powerManagement.cpuFreqGovernor = "performance";

  # ── Virtualisation ───────────────────────────────────────
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  networking.firewall.trustedInterfaces = [ "virbr0" ];

  # ── Firewall ─────────────────────────────────────────────
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 8123 24800 ];
  networking.firewall.allowedUDPPorts = [ 24800 ];

}
