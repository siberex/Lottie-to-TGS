# Lottie to TGS for Noto Emoji animations

Scripts to mass-convert Lottie animation files to TGS format for Telegram.

Uses [lottie toolkit](https://gitlab.com/mattbas/python-lottie/) by Mattia Basaglia

Source: [Noto Emoji animation](https://googlefonts.github.io/noto-emoji-animation/) by Google Fonts.

Published Telegram emoji pack: https://t.me/addemoji/NotoEmojiAnimated

## Process 

1. Prerequisites  

   - [jq](https://github.com/jqlang/jq)

   - [lottie toolkit](https://pypi.org/project/lottie/)

2. Download lottie file:

    ```bash
    wget https://fonts.gstatic.com/s/e/notoemoji/latest/1f979/lottie.json
    ```

3. [Rename](./rename.sh):

    ```bash
    mv lottie.json "$(jq -r .nm 'lottie.json').json"
    ```

4. [Convert](./convert.sh):

    ```bash
    lottie_convert.py input_file.json output_file.tgs
    tgs_check.py AnimatedSticker.tgs
    ```
