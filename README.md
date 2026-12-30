<p align="center"><img src="icon.png" width="128" alt=""></p>

<h1 align="center">Five Nights at Freddy's: Sister Location (Mature Audiences)</h1>

Shortly before *Sister Location* came out in 2016, Scott Cawthon said that it was too dark and would
be made friendlier, and published this joke version. This runs the Windows version on Linux with
Wine.

- [What you need](#what-you-need)
- [NixOS](#nixos) · [Debian, Ubuntu, Mint](#debian-ubuntu-mint) · [Fedora](#fedora) ·
  [Arch](#arch) · [Other Linux](#other-linux) · [Windows](#windows) · [macOS](#macos)
- [Playing](#playing)
- [How it works](#how-it-works)
- [If something doesn't work](#if-something-doesnt-work)
- [Licenses](#licenses)

## What you need

The game itself, `Five Nights at Freddys Sister Location Mature Audiences.7z`. It is not in the git
repository; the zip version of this project has it, unpacked, in the folder `Game`.

| File | SHA-256 |
| --- | --- |
| `Five Nights at Freddys Sister Location Mature Audiences.exe` | `00f9933f20b190801a70d4bdbef8e85c073cd62c0d74d0ae4639f83606f9c766` |

Also about 0.4 GB of disk space.

## NixOS

To just try it, without installing anything on your system (needs flakes turned on):

```sh
nix run github:KaleniG/five-nights-at-freddys-sister-location-mature-audiences -- install ~/Downloads/"Five Nights at Freddys Sister Location Mature Audiences.7z"
nix run github:KaleniG/five-nights-at-freddys-sister-location-mature-audiences
```

To install it, add the flake and turn it on:

```nix
# flake.nix
inputs.five-nights-at-freddys-sister-location-mature-audiences = {
  url = "github:KaleniG/five-nights-at-freddys-sister-location-mature-audiences";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

```nix
# NixOS configuration
imports = [ inputs.five-nights-at-freddys-sister-location-mature-audiences.nixosModules.default ];
programs.five-nights-at-freddys-sister-location-mature-audiences.enable = true;
hardware.graphics.enable32Bit = true;  # the game is a 32-bit program
```

or, with Home Manager:

```nix
imports = [ inputs.five-nights-at-freddys-sister-location-mature-audiences.homeManagerModules.default ];
programs.five-nights-at-freddys-sister-location-mature-audiences.enable = true;
```

Rebuild, then install the game itself once:

```sh
five-nights-at-freddys-sister-location-mature-audiences install ~/Downloads/"Five Nights at Freddys Sister Location Mature Audiences.7z"
```

After that, *Five Nights at Freddy's: Sister Location (Mature Audiences)* is in your app menu.

From the zip, without GitHub: `url = "path:/where/you/unpacked/it";`, or `nix run path:. -- install`
and then `nix run path:.` in the unpacked folder.

Options, with their defaults:

```nix
programs.five-nights-at-freddys-sister-location-mature-audiences = {
  gameFolder = null;  # where the game goes; e.g. "$HOME/Games/FiveNightsAtFreddysSisterLocationMatureAudiences"
                      # null: ~/.local/share/five-nights-at-freddys-sister-location-mature-audiences
  package = …;        # the launcher itself
};
```

There is also `overlays.default`, which adds
`pkgs.five-nights-at-freddys-sister-location-mature-audiences`.

## Debian, Ubuntu, Mint

```sh
sudo dpkg --add-architecture i386 && sudo apt update
sudo apt install wine wine32:i386 7zip xdotool
```

Then, in the folder with this README:

```sh
./five-nights-at-freddys-sister-location-mature-audiences install    # with the file or a folder behind it, if it is somewhere else
./five-nights-at-freddys-sister-location-mature-audiences menu       # adds it to your app menu
./five-nights-at-freddys-sister-location-mature-audiences            # starts it
```

## Fedora

```sh
sudo dnf install wine 7zip xdotool
```

Then the same three commands as for [Debian](#debian-ubuntu-mint).

## Arch

```sh
sudo pacman -S wine 7zip xdotool
```

Then the same three commands as for [Debian](#debian-ubuntu-mint).

## Other Linux

Install Wine 10 or newer with support for 32-bit programs, and `7z` (or `bsdtar`) for the archive,
`xdotool`. Then use the same three commands as for [Debian](#debian-ubuntu-mint).

## Windows

The script isn't for it. Unpack the file and start `Five Nights at Freddys Sister Location Mature
Audiences.exe`. Not tested here.

## macOS

[CrossOver](https://www.codeweavers.com/crossover) may run it, with the same steps as on Windows.
Not tested here.

## Playing

It is played with the mouse and the keyboard. Escape or Alt + F4 leaves the game.

All commands:

```
five-nights-at-freddys-sister-location-mature-audiences                  start the game
five-nights-at-freddys-sister-location-mature-audiences install [FILE]   set everything up
five-nights-at-freddys-sister-location-mature-audiences menu             add the game to the app menu (not needed on NixOS)
five-nights-at-freddys-sister-location-mature-audiences status           show what is installed where
```

Everything, also your progress, is in
`~/.local/share/five-nights-at-freddys-sister-location-mature-audiences`; to keep it somewhere else,
set `FIVENIGHTSATFREDDYSSISTERLOCATIONMATUREAUDIENCES_DIR` to that folder, or `gameFolder` on
[NixOS](#nixos). To remove everything, delete that folder and, if you used `menu`, also
`~/.local/share/applications/five-nights-at-freddys-sister-location-mature-audiences.desktop` and
`~/.local/share/icons/hicolor/256x256/apps/five-nights-at-freddys-sister-location-mature-audiences.png`.

## How it works

The game gets a Wine folder of its own. It is not changed in any way.

**Full screen.** The game makes its window as large as the desktop, but GNOME's bar would stay above
it. The script tells the desktop that the window is meant to be full screen.

Tested in December 2026 with Wine 11.21 on NixOS with GNOME. The other systems are not tested.

## If something doesn't work

- **"the game is already open", but it isn't:** something of Wine is still running;
  `WINEPREFIX=~/.local/share/five-nights-at-freddys-sister-location-mature-audiences/wine wineserver -k` ends it.
- **To see what Wine says:** start it from a terminal with `WINEDEBUG=` in front; the messages are then
  in `wine.log` in the game's folder.

## Licenses

- The script, the Nix files and this text: [MIT](LICENSE).
- The game and its pictures, including the one in `icon.png`: © Scott Cawthon. This project has nothing to do
  with them. Please don't upload the game here or ask for it in the issues.

`./make-zip "Five Nights at Freddys Sister Location Mature Audiences.7z"` packs this project together with the game into a zip in `dist/`, or in the
folder you name behind it, for your own computers (needs `zip` and `7z`).
