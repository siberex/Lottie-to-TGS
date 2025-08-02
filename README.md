# Noto Emoji Animation

https://googlefonts.github.io/noto-emoji-animation/

Download lottie:

```bash
wget https://fonts.gstatic.com/s/e/notoemoji/latest/1f979/lottie.json

# Rename
mv lottie.json "$(jq -r .nm 'lottie.json').json"
```

Convert:

```bash
lottie_convert.py input_file.json output_file.tgs
tgs_check.py AnimatedSticker.tgs
```

