{
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main = {
        capslock = "layer(control)";
        compose = "layer(meta)";

        # important for some games
        rightcontrol = "rightcontrol";
        rightshift = "rightshift";
      };
    };
  };
}

