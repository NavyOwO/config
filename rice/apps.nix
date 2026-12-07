{ pkgs, lib, config, ... }: {
  aquaris.persist.dirs = {
    "/var/lib/flatpak" = { };
  };

  programs = {
    steam = {
      enable = true;
      package = pkgs.steam.override {
        privateTmp = false;
        extraBwrapArgs = [ "--bind /persist /persist" ];
      };
    };

    wireshark = {
      enable = true;
      package = pkgs.wireshark;
    };
  };

  services.flatpak.enable = true;

  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };

  time.timeZone = "Europe/London";
  i18n.extraLocaleSettings.LC_TIME = "en_US.UTF-8";

  rice.unfreeNames = [
    "lunarclient"
    "osu-lazer-bin"
    "p7zip"
    "steam"
    "steam-unwrapped"
    "wootility"
  ];

  hardware = {
    logitech.wireless.enable = true;
    wooting.enable = true;
  };

  users.users = builtins.mapAttrs
    (_: _: { extraGroups = [ "adbusers" "wireshark" ]; })
    config.aquaris.users;

  home-manager.sharedModules = [{
    aquaris = {
      persist = {
        ".config/OpenRGB" = { };
        ".config/chromium" = { };
        ".config/equibop" = { };
        ".config/heroic" = { };
        ".config/lunarclient" = { };
        ".config/nicotine" = { };
        ".config/obs-studio" = { };
        ".config/openttd" = { };
        ".config/pulse" = { };
        ".config/wootility" = { };
        ".config/GIMP" = { };
        ".config/dolphinrc" = { };
        ".config/kdenliverc" = { };
        ".config/rustdesk" = { };

        ".mixxx" = { };
        ".java" = { };
        ".lunarclient" = { };
        ".minecraft" = { };
        ".mozilla" = { };
        ".thunderbird" = { };
        ".var/app/org.vinegarhq.Sober" = { };
        ".steam" = { };
        ".wine" = { };

        ".local/share/CKAN" = { };
        ".local/share/easyeffects" = { };
        ".local/share/Euro Truck Simulator 2" = { };
        ".local/share/PrismLauncher" = { };
        ".local/share/Rhythia" = { };
        ".local/share/Steam" = { };
        ".local/share/chatterino" = { };
        ".local/share/openttd" = { };
        ".local/share/osu" = { };
        ".local/share/umu" = { };
        ".local/share/zathura" = { };

        ".local/state/syncthing" = { };

        "Exports" = { };
        "Games" = { };
        "KeptDownloads" = { };
        "OBS" = { };
        "VMstuff" = { };
        "CodeStuff" = { };
        "OSUstuff" = { };
        "Movies" = { };
      };

      firefox = {
        enable = true;

        prefs = {
          # can't connect to livekit calls when DTLS v1.3 (772) is enabled
          # https://bugzilla.mozilla.org/show_bug.cgi?id=2033783
          "media.peerconnection.dtls.version.max" = 771;
        };

        settings.ui.invert = true; # don't hide anything
      };
    };

    home.pointerCursor.enable = true;

    services = {
      mpd-discord-rpc.enable = true;
      syncthing.enable = true;

      mako = {
        enable = true;

        settings = {
          font = "Iosevka NF";
          default-timeout = 7000;
          background-color = "#181818f2";
          text-color = "#ebebe2";
          border-radius = 3;
          border-color = "#ffffffc9";
          icon-location = "left";
          icon-border-radius = 999;
          output = "HDMI-A-1";
          layer = "overlay";
          anchor = "top-right";
          #on-notify = "exec mpv ${./notif.opus}";

          "app-name=flameshot" = {
            invisible = true;
          };
        };
      };

    };

    home.packages = with pkgs; [
      android-tools
      audacity
      chatterino7
      chromium
      ckan
      depotdownloader
      easyeffects
      equibop
      feh
      ffmpeg
      flameshot
      gimp
      grim
      heroic
      hyprpicker
      kdePackages.dolphin
      kdePackages.kdenlive
      krita
      libnotify
      lunar-client
      mangohud
      mixxx
      mpc
      mpd-discord-rpc
      mpv
      nicotine-plus
      nixpkgs-fmt
      nmap
      rustdesk-flutter
      nvtop
      openrgb
      openttd
      osu-lazer-bin
      oversteer
      p7zip-rar
      prismlauncher
      pulsemixer
      qbittorrent
      rmpc
      solaar
      swaybg
      tageditor
      thunderbird
      timezonemap
      umu-launcher
      wine
      wl-clipboard
      yt-dlp
      zathura

      (writeShellApplication {
        name = "flameshot-run";
        text = ''
          flameshot gui -r | wl-copy &
          grep -m1 flameshot < <(nc -U "$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock")
          pkill -SIGUSR1 waybar
          wait
          pkill -SIGUSR1 waybar
        '';
      })
    ];

    programs = {
      jujutsu.settings.signing.key = lib.mkForce "~/.ssh/id_main";

      libreoffice.enable = true;

      qalculate.enable = true;

      obs-studio = {
        enable = true;

        plugins = with pkgs.obs-studio-plugins; [
          obs-pipewire-audio-capture
          obs-vkcapture
        ];
      };

      rmpc = {
        enable = true;
        config = builtins.readFile ./rmpc.ron;
      };
    };

    xdg = {
      configFile."equibop-flags.conf".text = ''
        --wayland
      '';

      desktopEntries = {
        "com.obsproject.Studio" = {
          name = "OBS Studio";
          icon = "com.obsproject.Studio";
          exec = "env LD_LIBRARY_PATH=/run/opengl-driver/lib obs";
        };
      };
    };
  }];
}
