 #!/bin/bash

dest=$1
if [ "$dest" == "" ]; then
    echo "Usage: $0 <path to save OK5 dataset>"
    exit 1
fi

mkdir -p "$dest"

# Spatial RIRs (SOFA) only
wget --content-disposition -O "$dest/ok5measurements.zip" "https://zenodo.org/records/18622201/files/measurements.zip?download=1"

unzip -q "$dest/ok5measurements.zip" -d "$dest/ok5measurements" -x '__MACOSX/*'
rm "$dest/ok5measurements.zip"
