# modules/linux/networking.nix — NetworkManager + firewall defaults
{ config, lib, ... }:
{
  networking.networkmanager.enable = true;

  # ── WiFi ─────────────────────────────────────────────────
  networking.networkmanager.wifi.powersave = false;

  # iwd instead of wpa_supplicant: it can be told which bands to prefer.
  # NetworkManager has no global setting for this.
  networking.networkmanager.wifi.backend = "iwd";

  # Weighting applied when choosing between access points: favour 6 GHz,
  # then 5 GHz. 2.4 GHz stays usable where nothing else is in range.
  networking.wireless.iwd.settings.Rank = {
    BandModifier2_4GHz = 0.5;
    BandModifier5GHz = 2.0;
    BandModifier6GHz = 2.5;
  };

  # Regulatory domain, so cards that don't set their own aren't held to the
  # restrictive world defaults (country 00).
  boot.extraModprobeConfig = ''
    options cfg80211 ieee80211_regdom=US
  '';

  # ── Firewall ─────────────────────────────────────────────
  # Default: enabled. Per-host configs can `networking.firewall.enable = false;`
  networking.firewall = {
    enable = lib.mkDefault true;
    allowPing = true;
  };

  networking.firewall.allowedTCPPortRanges = [{ from = 24800; to = 24801; }];
  networking.firewall.allowedUDPPortRanges = [{ from = 24800; to = 24801; }];
  
}
