{ self, inputs, ... }:
{
  flake.nixosModules.shell =
    { pkgs, ... }:
    let
      nixpkgs-stable = inputs.nixpkgs-stable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in
    {
      programs.zsh.enable = true;
      environment.systemPackages = with pkgs; [
        atuin
        bat
        btop
        busybox
        curl
        # devenv
        eza
        fd
        ffmpeg
        fzf
        gh
        gh-dash
        gnupg
        jq
        jujutsu
        pass
        pi-coding-agent
        ripgrep
        ripgrep-all
        sesh
        smassh
        starship
        stow
        tealdeer
        timewarrior
        tmux
        yq-go
        zoxide
      ] ++ (with nixpkgs-stable; [
          yazi
          television
      ]);
    };
}
