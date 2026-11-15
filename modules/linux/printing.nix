# modules/linux/printing.nix — CUPS printing + network printer discovery
{ pkgs, ... }:
{
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      gutenprint
      gutenprintBin
      cnijfilter2
      canon-cups-ufr2
    ];
  };

  # cups-browsed's implicitclass:// queues fail with "No suitable destination
  # host found" when discovery hiccups; the printer below is declared statically.
  services.printing.browsed.enable = false;

  # Network printer auto-discovery via mDNS
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # Canon TS6000 over IPP Everywhere, addressed by its mDNS name so a DHCP
  # lease change doesn't break the queue.
  # model = "everywhere" makes lpadmin query the printer over the network, so
  # activation fails if the printer is asleep/offline or avahi isn't ready yet.
  # Start after avahi and don't let a failure abort nixos-rebuild switch.
  systemd.services.ensure-printers = {
    after = [ "avahi-daemon.service" "network-online.target" ];
    wants = [ "avahi-daemon.service" "network-online.target" ];
    serviceConfig = {
      SuccessExitStatus = "1";
    };
  };

  hardware.printers = {
    ensurePrinters = [
      {
        name = "Canon_TS6000_series";
        deviceUri = "ipp://89A8CD000000.local/ipp/print";
        model = "everywhere";
      }
    ];
    ensureDefaultPrinter = "Canon_TS6000_series";
  };
}
