{
  programs.luciole = {
    enable = true;
    settings = {
      schema_version = 1;
      browser = {
        view_mode = "grid";
        date_format = "friendly";
        time_format = "12h";
        chooser_show_preview = true;
        chooser_start_folder = "last";
        chooser_view_mode = "grid";
        background_opacity = 0.92;
      };
    };
  };
}
