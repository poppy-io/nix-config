{pkgs, ...}:
{
  # Declarative qwen-code settings live at system scope
  # (modules/system/ai.nix -> /etc/qwen-code/settings.json) so that the CLI
  # fully owns ~/.qwen/settings.json. Runtime permission grants written there
  # then survive `nh os switch` rebuilds instead of being wiped.
  home.packages = [ pkgs.qwen-code ];
}
