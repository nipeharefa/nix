{
  inputs,
  pkgs,
  ...
}:

let
  mkSopsCmd = name: secretPath:
    pkgs.writeShellScriptBin name ''
      exec ${pkgs.sops}/bin/sops -d "$HOME/secrets/${secretPath}"
    '';

  ai = with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
    claude-code
    dsh
    rtk
    qmd
    ai-memory
  ];

  # Shim agar binary opencode2 bisa dipanggil sebagai `opencode`.
  opencodeCli = pkgs.runCommandLocal "opencode-cli" { } ''
    mkdir -p $out/bin
    ln -s ${inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.opencode2}/bin/opencode2 \
          $out/bin/opencode
  '';

  redisCli = pkgs.runCommandLocal "redis-cli-only" { } ''
    mkdir -p $out/bin
    ln -s ${pkgs.valkey}/bin/redis-cli $out/bin/redis-cli
  '';

  pgCli = pkgs.runCommandLocal "pg-cli-only" { } ''
    mkdir -p $out/bin
    ln -s ${pkgs.postgresql_18}/bin/psql $out/bin/psql
  '';

  defaultPackages = with pkgs; [
    (mkSopsCmd "get_home_password" "home-password.yaml")

    pgCli
    opencodeCli

    bats

    nodejs_24
    yarn

    eza
    air

    python315
    uv
    graphviz

    yq-go
    jq

    redisCli

    fzy
    fastfetch
    tmuxinator

    envsubst
    hey
    cloudflared
    age

    direnv devenv

    hugo

    go_1_27 gopls
    golangci-lint go-mockery

    nixpkgs-fmt
    nixpkgs-review
    cachix

    opentofu ansible

    kubectl
    kubernetes-helm
    k9s
    kubectx
    kubelogin-oidc

    viddy

    cocoapods

    docker
    docker-compose
    colima

    sops

    pnpm_10
    bun

    git-cliff
    gh

    btop

    go-2fa
    ytt

    gnupg
    pinentry_mac

    mkcert

    bitwarden-cli
    bws

    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-mono
    nerd-fonts.fira-code

    multica-cli

    (google-cloud-sdk.withExtraComponents (
      with google-cloud-sdk.components;
      [
        gke-gcloud-auth-plugin
      ]
    ))
  ];
in
{
  home.packages = defaultPackages ++ ai;
}
