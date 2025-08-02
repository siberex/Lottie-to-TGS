# Lottie to TGS for Noto Emoji animations

Converter scripts from Lottie to TGS format for Telegram.

Source: [Noto Emoji animation](https://googlefonts.github.io/noto-emoji-animation/) by Google Fonts.

Published Telegram emoji pack: https://t.me/addemoji/NotoEmojiAnimated

## Process 

1. Download lottie file:

    ```bash
    wget https://fonts.gstatic.com/s/e/notoemoji/latest/1f979/lottie.json
    ```

2. [Rename](./rename.sh):

    ```bash
    mv lottie.json "$(jq -r .nm 'lottie.json').json"
    ```

3. [Convert](./convert.sh):

    ```bash
    lottie_convert.py input_file.json output_file.tgs
    tgs_check.py AnimatedSticker.tgs
    ```
