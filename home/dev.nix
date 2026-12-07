{ pkgs, ... }:

{
  home.packages = with pkgs; [
    rustup
    gcc
    gnumake
    pkg-config
    jdk25
    pnpm
    jq
    ripgrep
    nixd
    nil
    nixfmt
  ];

  home.sessionVariables.JAVA_HOME = "${pkgs.jdk25}/lib/openjdk";

  home.file.".jdks/21".source = "${pkgs.jdk21}/lib/openjdk";
  home.file.".jdks/25".source = "${pkgs.jdk25}/lib/openjdk";
  home.file.".gradle/gradle.properties".text = ''
    org.gradle.java.installations.paths=/home/px/.jdks/21,/home/px/.jdks/25
    org.gradle.java.installations.auto-download=false
  '';

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
