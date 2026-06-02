{ den, ... }:
{
  den.aspects.lsd.homeManager = { ... }: {
    programs.lsd = {
      enable = true;
      settings = {
        classic = false;
        blocks = [ "permission" "user" "group" "size" "date" "name" "git" ];
        color = {
          when = "always";
          theme = "custom";
        };
        date = "+%y%b%d %H:%M:%S";
        dereference = false;
        icons = {
          when = "always";
          theme = "fancy";
          separator = " ";
        };
        indicators = false;
        layout = "grid";
        recursion.enabled = false;
        size = "default";
        permission = "rwx";
        sorting = {
          column = "name";
          reverse = false;
          "dir-grouping" = "first";
        };
        "no-symlink" = false;
        "total-size" = false;
        hyperlink = "never";
        "symlink-arrow" = "➠";
        header = false;
        literal = false;
        "truncate-owner" = {
          after = null;
          marker = "";
        };
      };
      colors = {
        user = 6;
        group = 8;
        permission = {
          read = 120;
          write = 11;
          exec = 9;
          "exec-sticky" = 5;
          "no-access" = 59;
          octal = 120;
          acl = 120;
          context = 120;
        };
        date = {
          "hour-old" = 63;
          "day-old" = 62;
          older = 61;
        };
        size = {
          none = 59;
          small = 227;
          medium = 222;
          large = 203;
        };
        inode = {
          valid = 59;
          invalid = 52;
        };
        links = {
          valid = 120;
          invalid = 203;
        };
        "tree-edge" = 105;
        "git-status" = {
          default = 59;
          unmodified = 236;
          ignored = 59;
          "new-in-index" = 120;
          "new-in-workdir" = 120;
          typechange = 222;
          deleted = 203;
          renamed = 222;
          modified = 120;
          conflicted = 203;
        };
      };
    };
  };
}
