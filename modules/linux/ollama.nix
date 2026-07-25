# modules/linux/ollama.nix — Ollama local LLM server
#
# Toggle per-host with `features.ollama.enable = true;`.
# SECURITY: OLLAMA_HOST=0.0.0.0 binds the API to every interface so other
# LAN devices can use it. The NixOS firewall does NOT open port 11434 here,
# so remote access additionally requires a per-host firewall rule.
{ config, lib, pkgs, pkgs-unstable, ... }:
{
  options.features.ollama.enable =
    lib.mkEnableOption "OLLAMA" // { default = false; };

  config = lib.mkIf config.features.ollama.enable {

  environment.systemPackages = with pkgs; [
      vulkan-loader
      amdgpu_top
    ];

    services.ollama = {
      package = pkgs.ollama-rocm; #pkgs-unstable.ollama;
      enable = true;
      acceleration = "rocm";
      host = "0.0.0.0";
      port = 11434;

      environmentVariables = {
        OLLAMA_REASONING_PARSER = "deepseek_r1"; 
        OLLAMA_HOST = "0.0.0.0"; # Allow access from other devices on your network
      };
    };
  };
}
