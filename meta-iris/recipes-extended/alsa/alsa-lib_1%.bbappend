
# Remove some features to trim size

EXTRA_OECONF += " \
    --disable-aload \
    --disable-seq \
    --disable-ucm \
    --disable-topology \
    --disable-old-symbols \
    --disable-python \
"

# With --disable-ucm libasound can't read UCM profiles, so don't install them
RDEPENDS:${PN}:remove = "alsa-ucm-conf"
