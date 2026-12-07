{ lib, ... }:
let
  inherit (lib) genList listToAttrs mkOption pipe;
  inherit (lib.types) attrsOf bool coercedTo functionTo listOf luaInline nullOr
    number oneOf str submodule;

  mkWorkspace = name: {
    inherit name;

    value = {
      index = mkOption {
        type = str;
        readOnly = true;
        default = name;
      };

      icon = mkOption {
        type = str;
        default = name;
      };

      rules = mkOption {
        type = listOf (attrsOf (oneOf [ bool number str ]));
        default = [ ];
      };

      autostart = mkOption {
        type = coercedTo
          (listOf str)
          (x: f: map f.exec x)
          (functionTo (listOf luaInline));
        default = _: [ ];
      };
    };
  };
in
{
  home-manager.sharedModules = [{
    options.aquaris.hyprland = {
      monitors =
        let
          monitor = submodule {
            options = {
              output = mkOption {
                type = str;
              };

              mode = mkOption {
                type = str;
                default = "preferred";
              };

              position = mkOption {
                type = str;
                default = "auto";
              };

              scale = mkOption {
                type = number;
                default = 1.0;
              };

              transform = mkOption {
                type = number;
                default = 0;
              };
            };
          };
        in
        {
          primary = mkOption { type = monitor; };
          secondary = mkOption { type = nullOr monitor; default = null; };
        };

      workspaces = pipe 10 [
        (genList (x: toString (x + 1)))
        (x: x ++ ["name:secondary"])
        (map mkWorkspace)
        listToAttrs
      ];
    };
  }];
}
