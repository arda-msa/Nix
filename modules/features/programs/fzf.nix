{
  flake.modules.nixos.fzf = {
    programs.fzf = {
      keybindings = true;
      fuzzyCompletion = true;
    };
  };
}
