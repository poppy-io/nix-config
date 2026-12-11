{ pkgs, ... }:

let
  # Shared between the stable and unstable variants below.
  qwenPreset = {
    "qwen4-35b-a3b" = {
      hf-repo = "unsloth/Qwen4-35B-A3B-GGUF:UD-IQ4_XS";
      alias = "qwen4-35b-a3b";
      no-mmproj-auto = "true";    # coding CLI never uses vision; frees VRAM
      n-gpu-layers = "99";
      n-cpu-moe = "20";            # tune against VRAM
      moe-cache-mib = "1024";     # GPU cache for the CPU-resident experts
      ctx-size = "65536";
      flash-attn = "on";
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      jinja = "true";
      # lazy-mode "on" requires mmap, so keep these three together
      load-mode = "mmap";
      lazy-mode = "on";
      override-tensor = "per_layer_token_embd=CPU";
      threads = "12";             # CPU runs 20 MoE layers' experts; use SMT
      spec-type = "draft-mtp";    # experimental; drop if the arch lacks MTP support
      spec-draft-n-max = "3";
      temp = "1.0"; top-p = "0.95"; top-k = "20"; min-p = "0.0";
      presence-penalty = "0.0";
    };
  };

  # Declarative qwen-code settings, deployed to system scope
  # (/etc/qwen-code/settings.json) so the CLI fully owns ~/.qwen/settings.json
  # and runtime permission grants survive rebuilds.
  qwenSettings = {
    env.LOCAL_API_KEY = "none";
    security.auth.selectedType = "openai";
    model.name = "qwen4-35b-a3b";
    modelProviders.openai = [
      {
        id = "qwen4-35b-a3b";
        name = "Qwen4-35B-A3B (local)";
        envKey = "LOCAL_API_KEY";
        baseUrl = "http://127.0.0.1:8080/v1";
        generationConfig = {
          timeout = 300000;
          streamIdleTimeoutMs = 600000;
          maxRetries = 1;
          contextWindowSize = 65536;
          samplingParams = {
            temperature = 1.0;
            top_p = 0.95;
            top_k = 20;
            max_tokens = 8192;
          };
        };
      }
    ];
  };
in
{
  # --- GPU stack (RDNA4 / RADV) ---
  hardware.graphics.enable = true;

  # --- llama.cpp server ---
  services.llama-cpp = {
    enable = true;
    package = pkgs.llama-cpp-vulkan;

    settings.host = "127.0.0.1";
    settings.port = 8080;
    settings.models-preset =
      (pkgs.formats.ini { }).generate "models-preset.ini" qwenPreset;
  };

  # Fixes the shader-cache failure on the service (nixpkgs issue 441531)
  systemd.services.llama-cpp.environment = {
    XDG_CACHE_HOME = "/var/cache/llama-cpp";
    MESA_SHADER_CACHE_DIR = "/var/cache/llama-cpp";
  };

  # Declarative qwen-code settings at system scope. permissions.allow is merged
  # across all scopes, so the CLI's runtime grants in ~/.qwen/settings.json
  # union with these rather than being overwritten on rebuild.
  environment.etc."qwen-code/settings.json".text = builtins.toJSON qwenSettings;

  # for running vulkaninfo, llama-bench, etc. directly
  users.users.puppy.extraGroups = [ "video" "render" ];

  # Tools: vulkaninfo, a GPU monitor, and Node for qwen-code
  environment.systemPackages = with pkgs; [
    vulkan-tools
    amdgpu_top
    nodejs
  ];
}
