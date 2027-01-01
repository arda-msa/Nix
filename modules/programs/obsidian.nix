{
  flake.modules.homeManager.obsidian = {
    programs.obsidian = {
      enable = true;

      vaults = {
        notes.target = "Notes";
        work.target = "Work";
      };
    };
  };
}
