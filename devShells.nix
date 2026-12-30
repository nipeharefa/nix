##################################################################
#                       Development shells
##################################################################
{ pkgs, inputs }:
let
  rustmanPackage =
    inputs.rustman-nix.packages.${pkgs.stdenv.hostPlatform.system}.rustman;
  openRustman = pkgs.writeShellScriptBin "open-rustman" ''
    exec /usr/bin/open "${rustmanPackage}/Applications/Rustman.app" "$@"
  '';
in
{
  bun = pkgs.mkShell {
    buildInputs = [ pkgs.bun ];
  };
  fe = pkgs.mkShell {
    buildInputs = with pkgs; [
      nodejs_24
      yarn
      pnpm_10
    ];
  };
  flyctl = pkgs.mkShell {
    buildInputs = [ pkgs.flyctl ];
  };
  trivy = pkgs.mkShell {
    buildInputs = [ pkgs.trivy ];
  };
  swagger = pkgs.mkShell {
    buildInputs = with pkgs; [
      # Swagger
      swagger-codegen3
      graphviz
      openapi-generator-cli
    ];
  };
  gcloud = pkgs.mkShell {
    buildInputs = with pkgs; [
      (google-cloud-sdk.withExtraComponents ([
        google-cloud-sdk.components.gke-gcloud-auth-plugin
      ]))
    ];
  };
  rails = pkgs.mkShell {
    buildInputs = with pkgs; [
      ruby_3_4
      postgresql_17
      gnumake
      gsl
      libxml2
      libyaml
    ];
  };
  php = pkgs.mkShell {
    buildInputs = with pkgs; [
      php83
      php83Packages.composer
      phpstan
      php83Packages.php-cs-fixer
      phpunit
    ];
    shellHook = ''
      echo "PHP dev shell ready (php ${pkgs.php83.version})"
    '';
  };
  video = pkgs.mkShell {
    buildInputs = with pkgs; [
      ffmpeg
      python3
      python3Packages.playwright
      playwright-driver
      python3Packages.numpy
      python3Packages.scipy
      python3Packages.pillow
      fraunces
      inter
      jetbrains-mono
    ];
    PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
    shellHook = ''
      echo "video devShell ready (ffmpeg, playwright chromium, fonts)"
    '';
  };
  rustman = pkgs.mkShell {
    buildInputs = [
      rustmanPackage
      openRustman
    ];
    shellHook = ''
      echo "Rustman devShell ready. Run: open-rustman"
    '';
  };
  herdr = pkgs.mkShell {
    buildInputs =
      with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
      [
        herdr
        herdr-core
        herdr-app
      ];
    shellHook = ''
      echo "Herdr devShell ready (herdr-app, herdr, hc)"
    '';
  };
  rust = pkgs.mkShell {
    buildInputs = with pkgs; [
      rustc
      cargo
      rustfmt
      clippy
      rust-analyzer
      rustPlatform.rustLibSrc
      sccache
    ];
    RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
    # rust-vscode tooling prefixes rustc calls with the sccache binary (kept as-is)
    RUSTC_WRAPPER = "${pkgs.sccache}/bin/sccache";
    shellHook = ''
      export SCCACHE_DIR="$HOME/.cache/sccache";
      mkdir -p "$SCCACHE_DIR";
      if [ -z "$FISH_DEV_SHELL" ] && command -v fish >/dev/null 2>&1; then
        exec fish
      fi
    '';
  };
}
