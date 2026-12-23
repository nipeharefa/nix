{ config, ... }:

{
  programs.fish.shellInit = ''
    set -gx OPENCODE_OTLP_PROTOCOL http/protobuf
    set -gx OPENCODE_SPAN_ATTRIBUTES "host.name="(hostname)
  '';
}
