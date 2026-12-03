{
  flake.modules.nixos.base =
    {
      config,
      lib,
      pkgs,
      ...
    }:

    {
      nix.settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];

        extra-substituters = [ "https://noctalia.cachix.org" ];
        extra-trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        ];
      };

      # Set your time zone.
      time.timeZone = "America/Sao_Paulo";
      i18n.defaultLocale = "pt_BR.UTF-8";

      i18n.extraLocaleSettings = {
        LC_ADDRESS = "pt_BR.UTF-8";
        LC_IDENTIFICATION = "pt_BR.UTF-8";
        LC_MEASUREMENT = "pt_BR.UTF-8";
        LC_MONETARY = "pt_BR.UTF-8";
        LC_NAME = "pt_BR.UTF-8";
        LC_NUMERIC = "pt_BR.UTF-8";
        LC_PAPER = "pt_BR.UTF-8";
        LC_TELEPHONE = "pt_BR.UTF-8";
        LC_TIME = "pt_BR.UTF-8";
      };

      services = {
        # Configure keymap in X11
        xserver.xkb = {
          layout = lib.mkDefault "br";
          variant = lib.mkDefault "";
        };

        # Enable CUPS to print documents.
        printing.enable = true;
        # system-config-printer.enable = false; # App do DE para configurar a impressora

        # Enable sound with pipewire.
        pulseaudio.enable = false;
        pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
          # If you want to use JACK applications, uncomment this
          #jack.enable = true;

          # Use the WirePlumber session manager
          #wireplumber.enable = true;
        };

        kmscon = {
          enable = true;
          useXkbConfig = true;
          config = {
            font-name = "JetBrainsMono Nerd Font Mono";
            font-size = 14;
            hwaccel = true;
          };
        };

        openssh = {
          enable = true;
          settings = {
            PasswordAuthentication = false;
            PermitRootLogin = "no";
          };
        };

        dnscrypt-proxy = {
          enable = true;
          settings = {
            listen_addresses = [
              "127.0.0.1:53"
              "[::1]:53"
            ];

            doh_servers = true;
            dnscrypt_servers = false;
            server_names = [
              "quad9-doh-ip4-port443-filter-pri"
              "quad9-doh-ip6-port443-filter-pri"
              "quad9-doh-ip4-port5053-filter-pri"
            ];

            require_dnssec = true;
            ipv6_servers = true;

            bootstrap_resolvers = [
              "9.9.9.9:53"
              "149.112.112.112:53"
            ];
            netprobe_address = "9.9.9.9:53";

            cache = true;

            sources.public-resolvers = {
              urls = [
                "https://raw.githubusercontent.com/DNSCrypt/dnscrypt-resolvers/master/v3/public-resolvers.md"
                "https://download.dnscrypt.info/resolvers-list/v3/public-resolvers.md"
              ];
              cache_file = "/var/lib/dnscrypt-proxy/public-resolvers.md";
              minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
            };
          };
        };

        resolved.enable = false;

        # Enable touchpad support (enabled default in most desktopManager).
        # libinput.enable = true;
      };

      security.rtkit.enable = true;
      console.keyMap = "br-abnt2";

      # Define a user account. Don't forget to set a password with ‘passwd’.
      users.users."help" = {
        isNormalUser = true;
        description = "help";
        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      # Allow dynamically linked "generic Linux" binaries to run. See: https://nix.dev/permalink/stub-ld
      programs.nix-ld.enable = true;
      documentation.nixos.enable = false;

      environment.systemPackages = (with pkgs; [ ]) ++ (with pkgs.unstable; [ ]);

      # Some programs need SUID wrappers, can be configured further or are
      # started in user sessions.
      # programs.mtr.enable = true;
      # programs.gnupg.agent = {
      #   enable = true;
      #   enableSSHSupport = true;
      # };

      networking = {
        networkmanager = {
          enable = true;
          dns = "none";
        };

        nameservers = [
          "127.0.0.1"
          "::1"
        ];

        firewall = {
          enable = lib.mkDefault true;
          allowedTCPPorts = [ 22 ];
          # allowedUDPPorts = [ ... ];
        };

        # wireless.enable = true;  # Enables wireless support via wpa_supplicant.

        # Configure network proxy if necessary
        # proxy.default = "http://user:password@proxy:port/";
        # proxy.noProxy = "127.0.0.1,localhost,internal.domain";
      };

      # Copy the NixOS configuration file and link it from the resulting system
      # (/run/current-system/configuration.nix). This is useful in case you
      # accidentally delete configuration.nix.
      # system.copySystemConfiguration = true;
    };
}
