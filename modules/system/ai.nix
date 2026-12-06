{ pkgs, ... }:

let
  # Shared between the stable and unstable variants below.
  qwenPreset = {
    "qwen3.6-35b-a3b" = {
      hf-repo = "unsloth/Qwen3.6-35B-A3B-GGUF:UD-Q4_K_M";  # verify the repo/quant name on Hugging Face
      alias = "qwen3.6-35b-a3b";
      n-gpu-layers = "99";
      n-cpu-moe = "20";        # tune against VRAM
      ctx-size = "65536";
      flash-attn = "on";
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      jinja = "true";
      
      # Thinking-mode settings from the model card
      temp = "1.0";
      top-p = "0.95";
      top-k = "20";
      min-p = "0.0";
      presence-penalty = "1.5";
      repeat-penalty = "1.0";
    };
  };
in
{
  # --- GPU stack (RDNA4 / RADV) ---
  hardware.graphics.enable = true;

  # --- llama.cpp server ---
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-vulkan;   # try pkgs.llama-cpp-rocm to compare

    # nixos-unstable (RFC42 .settings):
    #settings.host = "127.0.0.1";
    #settings.port = 8080;
    #settings.models-preset =
    #  (pkgs.formats.ini { }).generate "models-preset.ini" qwenPreset;

    # nixos-25.11 stable instead (comment out the three lines above):
     host = "127.0.0.1";
     port = 8080;
     modelsPreset = qwenPreset;
  };

  # Fixes the shader-cache failure on the service (nixpkgs issue 441531)
  systemd.services.llama-cpp.environment = {
    XDG_CACHE_HOME = "/var/cache/llama-cpp";
    MESA_SHADER_CACHE_DIR = "/var/cache/llama-cpp";
  };

  # for running vulkaninfo, llama-bench, etc. directly
  users.users.puppy.extraGroups = [ "video" "render" ];

  # Tools: vulkaninfo, a GPU monitor, and Node for qwen-code
  environment.systemPackages = with pkgs; [
    vulkan-tools
    amdgpu_top
    nodejs
  ];
}
