# MacTahoe GTK theme, icons, and cursors from vinceliuice's repos.
pkgs:

{
  macTahoeTheme = pkgs.stdenvNoCC.mkDerivation {
    pname = "mactahoe-gtk-theme";
    version = "master";

    src = pkgs.fetchFromGitHub {
      owner = "vinceliuice";
      repo = "MacTahoe-gtk-theme";
      rev = "master";
      hash = "sha256-XzvLVclV0My+2dq2+7CYBn9GsJy3BZzOBiqhjjiGv0M=";
    };

    dontBuild = true;

    installPhase = ''
      mkdir -p $out/share/themes
      cp -r src/* $out/share/themes/
    '';
  };

  mactahoe-icons = pkgs.stdenvNoCC.mkDerivation {
    pname = "mactahoe-icon-theme";
    version = "unstable";

    src = pkgs.fetchFromGitHub {
      owner = "vinceliuice";
      repo = "MacTahoe-icon-theme";
      rev = "main";
      sha256 = "sha256-CXZn4r1B+eB2Uv00vutFGQjOKJIia/I5RkPOBAAJKYA=";
    };

    installPhase = ''
      mkdir -p $out/share/icons
      cp -r src/* $out/share/icons/
    '';
  };

  mactahoe-cursors = pkgs.stdenvNoCC.mkDerivation {
    pname = "mactahoe-cursors";
    version = "unstable";

    src = pkgs.fetchFromGitHub {
      owner = "vinceliuice";
      repo = "MacTahoe-icon-theme";
      rev = "main";
      sha256 = "sha256-CXZn4r1B+eB2Uv00vutFGQjOKJIia/I5RkPOBAAJKYA=";
    };

    installPhase = ''
      mkdir -p $out/share/icons/MacTahoe
      cp -r cursors/* $out/share/icons/MacTahoe/
    '';
  };
}
