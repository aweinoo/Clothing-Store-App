import os
import re

# Path to your fonts directory
fonts_dir = 'assets/fonts'

# Regex to match suffix like -BF64829e... before .ttf
pattern = re.compile(r'-BF[a-fA-F0-9]+(?=\.ttf$)')

# Loop through files in the directory
for filename in os.listdir(fonts_dir):
    if filename.endswith('.ttf'):
        new_name = re.sub(pattern, '', filename)
        if new_name != filename:
            old_path = os.path.join(fonts_dir, filename)
            new_path = os.path.join(fonts_dir, new_name)
            os.rename(old_path, new_path)
            print(f'Renamed: {filename} → {new_name}')
