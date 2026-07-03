{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:

let
  inherit (import ../packages/mactahoe.nix pkgs)
    macTahoeTheme
    mactahoe-icons
    mactahoe-cursors
    ;
in
{
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ];

  home.packages = with pkgs; [
    crystal-dock
    sassc
    macTahoeTheme
    mactahoe-icons
    mactahoe-cursors
  ];

  programs.plasma = {
    enable = true;

    kwin = {
      effects = {
        blur.enable = true;
      };
    };
    panels = [
      # ===== Top macOS-style menu bar =====
      {
        location = "top";
        height = 28;

        widgets = [
          # ===== LEFT =====
          "org.kde.plasma.kickoff"
          "org.kde.plasma.appmenu"

          # ===== PUSH EVERYTHING AFTER THIS TO RIGHT =====
          "org.kde.plasma.panelspacer"

          # ===== RIGHT =====
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
        ];
      }

      # ===== Bottom dock =====
      {
        location = "bottom";
        floating = true;
        alignment = "center";

        height = 48;
        hiding = "dodgewindows";

        widgets = [
          { name = "org.kde.plasma.panelspacer"; }
          {
            name = "org.kde.plasma.icontasks";

            config = {
              launchers = [
                "applications:org.kde.dolphin.desktop"
                "applications:brave-browser.desktop"
                "applications:rio.desktop"
                "applications:dev.zed.Zed.desktop"
              ];
            };
          }
          { name = "org.kde.plasma.panelspacer"; }
        ];
      }
    ];
  };

  xdg.configFile."autostart/crystal-dock.desktop".source =
    "${pkgs.crystal-dock}/share/applications/crystal-dock.desktop";

  xdg.configFile."gtk-3.0/settings.ini".force = true;
  xdg.configFile."gtk-4.0/settings.ini".force = true;
  xdg.configFile."kdeglobals".force = true;
  xdg.configFile."kdeglobals".text = ''
    [Icons]
    Theme=MacTahoe
    [Cursor]
    Theme=MacTahoe
    Size=24
  '';

  xdg.autostart.enable = true;

  home.pointerCursor = {
    package = mactahoe-cursors;
    name = "MacTahoe";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  qt = {
    enable = true;
    platformTheme = "qtct";
  };

  gtk = {
    enable = true;

    theme = {
      name = "MacTahoe-Dark";
      package = macTahoeTheme;
    };

    iconTheme = {
      name = "MacTahoe";
    };

    gtk3.extraConfig = {
      Settings = ''
        gtk-application-prefer-dark-theme=1
      '';
    };
  };
}
