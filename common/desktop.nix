{pkgs, ...}: {
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
    ];

    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = ["JetBrainsMono Nerd Font"];
      };
    };
  };

  programs.firefox.enable = true;

  # 1Password via the NixOS modules (not home.packages): the CLI module adds a
  # setgid `onepassword-cli` wrapper in /run/wrappers/bin, which the desktop
  # app requires before it will trust `op` for app integration.
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = ["mebaran"];
  };

  hardware.uinput.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  #services.displayManager.sddm.enable = true;
  services.displayManager.cosmic-greeter.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.desktopManager.cosmic.enable = true;

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Niri DE
  programs.niri.enable = true;
  programs.niri.package = pkgs.niri;
  services.displayManager.defaultSession = "niri";

  xdg.portal.config.niri = {
    default = [
      "gnome"
      "gtk"
    ];
    "org.freedesktop.impl.portal.Access" = ["gtk"];
    "org.freedesktop.impl.portal.FileChooser" = [
      "cosmic"
      "gtk"
    ];
    "org.freedesktop.impl.portal.Notification" = ["gtk"];
    "org.freedesktop.impl.portal.Secret" = ["gnome-keyring"];
  };
}
