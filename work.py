import zipfile
import os
from pathlib import Path
import shutil

# Define paths
zip_path = "assets/beatrice-font-family-1751067992-0.zip"
extract_dir = "assets/extract_fonts"
export_dir = "assets/fonts"

# Create directories if they don't exist
os.makedirs(extract_dir, exist_ok=True)
os.makedirs(export_dir, exist_ok=True)

# Extract the zip file
with zipfile.ZipFile(zip_path, 'r') as zip_ref:
    zip_ref.extractall(extract_dir)

# Copy all TTF files into the export directory
ttf_files = list(Path(extract_dir).rglob("*.ttf"))
for ttf_file in ttf_files:
    shutil.copy(ttf_file, export_dir)

# List the copied TTF files
copied_files = [f.name for f in Path(export_dir).glob("*.ttf")]
copied_files