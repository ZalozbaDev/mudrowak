# Overview of all (useful) whisper models

## Korla

https://huggingface.co/spaces/Korla/hsb_stt_demo

https://huggingface.co/Korla/whisper-large-hsb

https://huggingface.co/Korla/whisper-large-v3-turbo-hsb

https://huggingface.co/Korla/whisper-large-v3-turbo-dsb

## danielzoba

https://huggingface.co/danielzoba/whisper_small_adapted_2024_06_03

## DILHTWD

https://huggingface.co/DILHTWD/whisper-large-v3-hsb

https://huggingface.co/DILHTWD/whisper-large-v3-turbo-hsb

## zalozbadev

https://huggingface.co/zalozbadev/whisper_small_v3_2024_10

## DigitalLabs42

https://huggingface.co/DigitalLabs42/whisper-medium-hsb-v1

https://huggingface.co/DigitalLabs42/whisper-large-hsb-v1

# model conversion

|model name|language(s)|ggml support|coreml support|ct2 support|forcealign|lm fusion|quantization|
|----------|-----------|------------|--------------|-----------|----------|---------|------------|
|Korla/hsb_stt_demo                                            |hsb|x| | | | | |
|Korla/whisper-large-hsb                                       |hsb|x| | | | | |
|danielzoba/whisper_small_adapted_2024_06_03                   |hsb|x| | | | | |
|DILHTWD/whisper-large-v3-hsb                                  |hsb|x| | | | | |
|zalozbadev/whisper_small_v3_2024_10                           |hsb|x| | | | | |
|Korla/whisper-large-v3-turbo-hsb                              |hsb|x|x| | | | |
|Korla/whisper-large-v3-turbo-hsb-0                            |hsb|x|x| | | | |
|DILHTWD/whisper-large-v3-turbo-hsb                            |hsb|x| | | | | |
|DigitalLabs42/whisper-medium-hsb-v1                           |hsb|x| | | | | |
|DigitalLabs42/whisper-large-hsb-v1                            |hsb|x| | | | | |
|DigitalLabs42/whisper-large-hsb-v1-version2 (separate branch) |hsb|x| | | | | |
|Korla/whisper-large-v3-turbo-dsb                              |dsb|x| | | | | |
|zalozbadev/whisper-large-v3-turbo-hsb                         |hsb|x| | | | | |
|zalozbadev/whisper-large-v3-turbo-hsb-aug                     |hsb|x| | | | | |
|zalozbadev/whisper-large-v3-turbo-hsb-aug-longest-trained     |hsb|x| | | | | |
|primeline/whisper-large-v3-german                             |de |x| | | | | |
|openai/whisper-large-v3-turbo                                 |multi|x| | | | | |
|openai/whisper-large-v3                                       |multi|x| | | | | |
|Korla/whisper-large-v3-turbo-hsb-v1                           |hsb|x| | | | |x|
|Korla/whisper-large-v3-turbo-hsb-translation-v1               |hsb|x| | | | | |
|Korla/whisper-large-v2-hsb-translate                          |hsb|x| | | | | |
|zalozbadev/whisper-large-v3-turbo-hsb-aug-v2                  |hsb|x| | | | |x|
|Korla/whisper-large-turbo-v3-dsb-v1                           |dsb|x| | | | | |
|Systran/faster-whisper-large-v2                               |de | | |x| | | |   

replace MODEL variable with "USERNAME/MODELNAME" 

```code

docker build --progress=plain -t convert_to_ggml .
mkdir ~/cache
mkdir ~/whisper_models/
docker run -e MODEL="Korla/whisper-large-v3-turbo-hsb-0" --mount type=bind,source=$HOME/cache,target=/cache/ --mount type=bind,source=$HOME/whisper_models,target=/output/ -it convert_to_ggml /convert.sh 

```

add e.g. '-e QUANTIZE="q5_1"' if you want an additional quantized version of the model.

(for MacOS do not forget the special instructions for the "coreml/" folder!)
