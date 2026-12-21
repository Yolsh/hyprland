{
  description = "Yolsh Hyprland Config";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    supportedSystems = ["x86_64-linux" "aarch64-linux"];
    forAllSystems = f: nixpkgs.lib.genAttrs supportedSystems (system: f (import nixpkgs {inherit system;}));
  in {
    packages = forAllSystems (
      pkgs: let
        hyprland = {
          pkgs,
          runtimePkgs ? null,
          dynLua ? null,
        }:
          pkgs.symlinkJoin (let
            hyprConf = pkgs.writeText "hyprland.lua" ''
              package.path = package.path .. ";${./src}/?.lua" .. ";${./src}/?/init.lua"
              ${
                if dynLua == null
                then ""
                else dynLua
              }
              dofile("${./hyprland.lua}")
            '';
          in {
            name = "hyprland";
            paths =
              [
                pkgs.hyprland
                pkgs.hyprland-guiutils
                runtimePkgs
              ]
              ++ (
                if runtimePkgs == null
                then []
                else runtimePkgs
              );
            nativeBuildInputs = [pkgs.makeWrapper];
            postBuild = ''
              		  wrapProgram $out/bin/start-hyprland --prefix PATH : ${pkgs.lib.makeBinPath [pkgs.hyprland]} \
              		  --add-flags "-- --config ${hyprConf}"
            '';
            meta.mainProgram = "start-hyprland";
            passthru.version = pkgs.hyprland.version;
          });
      in {
        default = pkgs.lib.makeOverridable hyprland {
          inherit pkgs;
        };
      }
    );
  };
}
