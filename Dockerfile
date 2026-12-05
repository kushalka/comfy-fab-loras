# syntax=docker/dockerfile:1.7
FROM ghcr.io/saladtechnologies/comfyui-api:comfy0.7.0-api1.16.1-torch2.8.0-cuda12.8-runtime

SHELL ["/bin/bash", "-lc"]

RUN --mount=type=secret,id=civitai_token \
    TOKEN="$(cat /run/secrets/civitai_token)" && \
    mkdir -p /opt/ComfyUI/models/loras && \
    curl -fL --retry 4 --retry-delay 3 -H "Authorization: Bearer ${TOKEN}" \
      -o /opt/ComfyUI/models/checkpoints/fabricatedXL_v70.safetensors \
      "https://civitai.com/api/download/models/2565333" && \
    for spec in \
      "mimi_typh.safetensors 1901502" \
      "illustriousxl_senzawa_vtuber.safetensors 1671651" \
      "everlasting_summer_alice_lora_ixl.safetensors 2360071" \
      "everlasting_summer_jenya_lora.safetensors 259945" \
      "everlasting_summer_slavyana_lora_pony.safetensors 1855685" \
      "everlasting_summer_ulyana_lora_ixl.safetensors 733255" \
      "katawa_shoujo_charpack_illust.safetensors 2216840" \
      "everlasting_summer_lena_lora_ixl.safetensors 980057" \
      "winxclub_flora_s1.safetensors 121434" \
      "zzz_belle_illustriousxl.safetensors 2033532"; do \
      set -- $spec; \
      curl -fL --retry 4 --retry-delay 3 -H "Authorization: Bearer ${TOKEN}" \
        -o "/opt/ComfyUI/models/loras/$1" "https://civitai.com/api/download/models/$2"; \
    done && \
    ls -lh /opt/ComfyUI/models/checkpoints /opt/ComfyUI/models/loras
