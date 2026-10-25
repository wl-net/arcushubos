
# Remove some features to trim size

EXTRA_OECONF += " \
    --disable-bat \
    --disable-alsatest \
    --disable-alsaloop \
    --disable-alsamixer \
    --disable-xmlto \
    --disable-rst2man \
    --disable-largefile \
"

# Remove test .wav files
FILES:${PN}-speaker-test = "${bindir}/speaker-test"
# speaker-test comes from do_split_packages, so its FILES isn't in the
# do_package signature; without this sstate keeps serving the wav files.
do_package[vardeps] += "FILES:${PN}-speaker-test"

INSANE_SKIP:${PN} = "installed-vs-shipped"