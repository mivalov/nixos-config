{
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.hm.gvariant) mkTuple;
in
{
  imports = [
    ./global
    ../mvalov/optional/bash.nix
    ../mvalov/optional/git.nix
    ../common/optional/gnome
    ../common/optional/fonts.nix
    ../common/optional/office.nix
    ../common/optional/gaming
    ../common/optional/joplin.nix
    ../common/optional/keepassxc.nix
    ../common/optional/zed-editor.nix
  ];

  home.packages = with pkgs; [
    discord
    google-chrome
    rustdesk-flutter
    signal-desktop
    vlc
  ];

  dconf.settings = {
    "org/gnome/desktop/input-sources" = {
      sources = lib.mkForce [
        (mkTuple [
          "xkb"
          "de"
        ])
        (mkTuple [
          "xkb"
          "us"
        ])
        (mkTuple [
          "xkb"
          "bg"
        ])
      ];
    };
    "org/gnome/desktop/interface" = {
      color-scheme = "default";
    };
    "org/gnome/shell" = {
      favorite-apps = [
        "google-chrome.desktop"
        "org.gnome.Console.desktop"
        "dev.zed.Zed.desktop"
        "discord.desktop"
        "signal.desktop"
        "appimagekit-joplin.desktop"
        "org.keepassxc.KeePassXC.desktop"
        "rustdesk.desktop"
        "org.gnome.Nautilus.desktop"
        "org.gnome.Settings.desktop"
      ];
    };
    "system/locale" = {
      region = "bg_BG.UTF-8";
    };
  };
}
