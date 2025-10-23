{ ... }:
{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      upgrade = true;
      cleanup = "zap";
    };

    caskArgs.no_quarantine = true;
    global.brewfile = true;

    # homebrew is best for GUI apps
    # nixpkgs is best for CLI tools
    casks = [
      # Browsers
      #"firefox"
      "google-chrome"
      #"chromium"
      "brave-browser"
      #"arc"
      "vivaldi"

      # Collab & Messaging
      #"discord"
      #"keybase"
      "microsoft-teams"
      #"signal"
      #"telegram"
      #"slack"

      # Dev
      #"alacritty"
      #"kitty"
      "docker-desktop"
      #"rancher"  
      "visual-studio-code"
      #"cursor"
      # Better install manually if needed:
      #"parallels"
      #"vmware-fusion"

      # Graphics
      #"drawio"
      #"rawtherapee"
      #"sketch"

      # Mac Utilities
      "appcleaner"
      #"rectangle"
      #"hiddenbar"
      #"setapp"
      #"bartender"
      #"contexts"
      #"flux"
      #"hammerspoon"
      #"karabiner-elements"
      #"raycast"
      "iterm2"
      "keyboard-maestro"
      "choosy"
      "textexpander"
      #"alt-tab"
      #"topnotch"
      #"path-finder"
      "languagetool-desktop"
      #"devonthink"
      #"duet"
      #"krisp"
      #"macwhisper"
      #"bettertouchtool"
      "hazel"
      #"jordanbaird-ice"
      "caffeine"
      #"znotch"
      "synology-drive"

      # Making
      "autodesk-fusion"
      #"kicad"
      "bambu-studio"
      #"prusaslicer"

      # Media
      #"spotify"
      #"vlc"

      # Office
      #"microsoft-office"
      #"libreoffice"

      # Note taking
      "obsidian"
      #"notion"
      #"notion-calendar"
    
      # Tools
      "1password"
      "1password-cli"
      #"viscosity"
      #"keeweb"
      #"the-unarchiver"
      "royal-tsx"
      "warp"
      "bing-wallpaper"
      #"raspberry-pi-imager"
      #"evernote"
      #"google-drive"
      #"cheatsheet"
      "balenaetcher"
      #"syncthing"
      #"logi-options-plus"
      #"logitune"
      #"rewind"  # local ai capturing everything
      "gcloud-cli"
      "rustdesk"
      "ghostty"
      "block-goose"
      "tailscale-app"
      
      # ai
      "lm-studio"
      
      # Fonts
      "font-caskaydia-cove-nerd-font"
      "font-fira-code-nerd-font"
      "font-cascadia-code-pl"
      "font-sauce-code-pro-nerd-font"
    ];
    brews = [
      "mas"
      "watch"
      "python3"
      "pipx"
      "pyenv"
      "pyenv-virtualenv"
      "npm"
      "kind"
      "viddy"
      "block-goose-cli"
      "gemini-cli"
    ];

    taps = [
      "zkondor/dist"
    ];
  };
}
