# modules/linux/ollama.nix — Ollama local LLM server
#
# Toggle per-host with `features.ollama.enable = true;`.
# SECURITY: the API has no authentication, so it binds to localhost only.
# For LAN access, set `services.ollama.host` per-host and open 11434 on a
# specific interface (networking.firewall.interfaces."<if>".allowedTCPPorts)
# or put an authenticating reverse proxy in front.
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
      host = "127.0.0.1";   # localhost only; see header note for LAN access
      port = 11434;

      environmentVariables = {
        OLLAMA_REASONING_PARSER = "deepseek_r1";
      };
    };
  };
}
