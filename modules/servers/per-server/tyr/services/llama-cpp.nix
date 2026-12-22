{pkgs, ...}: {
  services.llama-cpp = {
    enable = true;
    settings.models-preset = (pkgs.formats.ini {}).generate "models-preset.ini" {
      "QWEN-3.5-2B" = {
        hf-repo = "unsloth/Qwen3.5-2B-GGUF";
        hf-file = "Qwen3.5-2B-Q4_K_M.gguf";
        alias = "qwen3.5-2b";
        # classification job tuning:
        ctx-size = 4096;
        parallel = 1;
        temp = 0;
        top-k = 1;
        reasoning-budget = 0; # kill any thinking
        no-mmproj = true; # text-only job; skip the vision projector download
        load-on-startup = true; # optional; otherwise first request triggers download+load
      };
    };
    settings = {
      host = "10.89.0.1";
      port = 8080;
    };
  };

  # Only let n8n communicate with it
  networking.firewall.interfaces."podman1".allowedTCPPorts = [8080];
}
