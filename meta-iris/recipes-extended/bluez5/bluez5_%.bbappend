FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# Use our default init file (GATT access patch no longer needed — bluez 5.72 allows it by default)
SRC_URI += " \
	file://bluetooth.init \
	"

# Strip down package, in particular remove readline due to GPLv3 issues!
PACKAGECONFIG = "\
    ${@bb.utils.filter('DISTRO_FEATURES', 'systemd', d)} \
    tools \
    deprecated \
"

# Add some experimental features for server support
EXTRA_OECONF += "\
  --enable-experimental \
"

# Replace init file
do_compile:prepend() {
    cp ${UNPACKDIR}/bluetooth.init ${UNPACKDIR}/init
}

# btmon and hcidump are debug tools; split them out of bluez5 so the release
# image doesn't ship them (the dev image installs this package).  hcidump
# can't be dropped by configure option: it shares --enable-deprecated with
# hciattach/hciconfig/hcitool, which we use.
PACKAGES =+ "${PN}-trace-tools"
FILES:${PN}-trace-tools = "${bindir}/btmon ${bindir}/hcidump"
# Keep the package even if a PACKAGECONFIG change stops building both tools,
# so the dev image that installs it still builds
ALLOW_EMPTY:${PN}-trace-tools = "1"
RPROVIDES:${PN}:remove = "bluez-hcidump"
RPROVIDES:${PN}-trace-tools += "bluez-hcidump"
