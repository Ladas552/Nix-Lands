{
  # hosted on my most powerfull gpu, which is my pc's rx6700xt
  enable = false;
  hosts = [ "pc" ];
  config =
    { pkgs, ... }:
    {
      services.llama-cpp = {
        enable = true;
        package = pkgs.llama-cpp-rocm;
        settings = {
          port = 11433;
          # get the model automatically from hugging face

          # gemma 4 12b at 36t/s, can't process images tho
          # hf-repo = "unsloth/gemma-4-12b-it-GGUF";
          # hf-file = "gemma-4-12b-it-Q4_K_M.gguf";

          # friend asked to test this one, suppouse to run on 12GB Vram, runs 12t/s, but only with gpu-layers = 30
          # hf-repo = "AtomicChat/Qwen4-35B-A3B-Uncensored-GGUF";
          # hf-file = "Qwen4-35B-A3B-Uncensored-AD-IQ2_XS.gguf";

          # hermes based on llama-3.1, 35t/s
          hf-repo = "NousResearch/Hermes-3-Llama-3.1-8B-GGUF";
          hf-file = "Hermes-3-Llama-3.1-8B.Q8_0.gguf";

          # whatever slop suggested
          gpu-layers = 99; # offload everything, capped at model's real layer count
          # n-cpu-moe = 24; # experts of the first N layers stay in RAM; lower it until VRAM is nearly full
          ctx-size = 16384; # raise once you confirm it fits in 12GB
          flash-attn = "auto"; # "on" can SIGABRT on gfx1031 - test manually before forcing it
          cache-type-k = "f16"; # don't quantize KV cache yet - pairs badly with FA issues on RDNA2
          cache-type-v = "f16";

          batch-size = 512; # default
          ubatch-size = 128; # lower than default 512 — RDNA2 often does better with smaller ubatch

          temp = 0.8;
          top-p = 0.95;
          top-k = 40;
          repeat-penalty = 1.1;
          min-p = 0.05;
          jinja = true;
        };
      };

      # Reverse proxy
      services.caddy.virtualHosts."llama-cpp.ladas552.me" = {
        useACMEHost = "ladas552.me";
        extraConfig = ''
          reverse_proxy localhost:11433
        '';
      };

      # Only allow Tailscale
      networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 11433 ];

      # persist for Impermanence
      system.nixos-core.persistence.stores."/cache".directories = [
        {
          target = "/var/lib/private/llama-cpp";
          owner = "nobody";
          group = "nogroup";
        }
        {
          target = "/var/cache/private/llama-cpp";
          owner = "nobody";
          group = "nogroup";
        }
      ];
    };
}
