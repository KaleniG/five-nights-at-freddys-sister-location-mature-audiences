{ lib
, stdenv
, makeWrapper
, makeDesktopItem
, copyDesktopItems
, winePackages
  # Not called "wine", or callPackage would fill in the stable 11.0.
, winePackage ? (if lib.versionAtLeast winePackages.stable.version "11.21" then winePackages.stable else winePackages.unstable)
, coreutils
, findutils
, gnugrep
, gnused
, libnotify
, p7zip
, util-linux
, xdotool
  # Where the game is kept, e.g. "$HOME/Games/FiveNightsAtFreddysSisterLocationMatureAudiences".
  # null: ~/.local/share/five-nights-at-freddys-sister-location-mature-audiences
, gameFolder ? null
}:

let
  wrapperArgs = [
    "--set" "FIVENIGHTSATFREDDYSSISTERLOCATIONMATUREAUDIENCES_PACKAGED" "1"
    "--prefix" "PATH" ":" (lib.makeBinPath [
      winePackage coreutils findutils gnugrep gnused libnotify p7zip util-linux xdotool
    ])
  ] ++ lib.optionals (gameFolder != null) [
    # Double quotes, so that $HOME in it works.
    "--run" ''export FIVENIGHTSATFREDDYSSISTERLOCATIONMATUREAUDIENCES_DIR="''${FIVENIGHTSATFREDDYSSISTERLOCATIONMATUREAUDIENCES_DIR:-${gameFolder}}"''
  ];
in
stdenv.mkDerivation {
  pname = "five-nights-at-freddys-sister-location-mature-audiences";
  version = "1.0.0";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [ ./five-nights-at-freddys-sister-location-mature-audiences ./icon.png ];
  };

  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
  dontConfigure = true;
  dontBuild = true;

  desktopItems = [
    (makeDesktopItem {
      name = "five-nights-at-freddys-sister-location-mature-audiences";
      desktopName = "Five Nights at Freddy's: Sister Location (Mature Audiences)";
      comment = "The joke version for mature audiences";
      exec = "five-nights-at-freddys-sister-location-mature-audiences";
      icon = "five-nights-at-freddys-sister-location-mature-audiences";
      categories = [ "Game" ];
      startupWMClass = "five-nights-at-freddys-sister-location-mature-audiences";
    })
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 five-nights-at-freddys-sister-location-mature-audiences $out/bin/five-nights-at-freddys-sister-location-mature-audiences
    install -Dm644 icon.png $out/share/icons/hicolor/256x256/apps/five-nights-at-freddys-sister-location-mature-audiences.png
    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/five-nights-at-freddys-sister-location-mature-audiences ${lib.escapeShellArgs wrapperArgs}
  '';

  meta = {
    description = "Setup and launcher for Five Nights at Freddy's: Sister Location (Mature Audiences) (2016) with Wine; the game itself is not included";
    homepage = "https://github.com/KaleniG/five-nights-at-freddys-sister-location-mature-audiences";
    license = lib.licenses.mit;
    mainProgram = "five-nights-at-freddys-sister-location-mature-audiences";
    platforms = [ "x86_64-linux" ];
  };
}
