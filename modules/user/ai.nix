{pkgs, ...}:
let
  qwenSettings = {
    env.LOCAL_API_KEY = "none";
    security.auth.selectedType = "openai";
    model.name = "qwen3.6-35b-a3b";
    modelProviders.openai = [
      {
        id = "qwen3.6-35b-a3b";
        name = "Qwen3.6-35B-A3B (local)";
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
  home.file.".qwen/settings.json".text = builtins.toJSON qwenSettings;

  home.packages = [ pkgs.qwen-code ];
}
