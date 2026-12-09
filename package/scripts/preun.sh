#!/system/bin/sh
# Put media_codecs.xml and /system/lib back the way they were before install.
#
# Always exits 0: NEMESIS runs this before every update too, and a failing
# preuninstall blocks both update and uninstall (the Manager only says
# "Operation failed."). When the stock files can't be put back, the patched
# XML and the decoders it names stay together, which plays video as before,
# the stock copy stays in /data/nemesis/backup/media.codecs, and the next
# install of this package puts it back before it starts.
. ./scripts/common.sh
log "preuninstall $ID"
retire_stale_backup
if ! system_rw; then
    log "WARN: could not unlock /system - the codec fix stays in place; stock copy kept in $STATE"
    toast "Video codec fix: could not unlock the system partition, so the codec changes stay in place. Reinstalling the codec fix puts the stock files back."
    exit 0
fi
if ! undo; then
    system_restore_mount
    log "WARN: could not put everything back - stock copy kept in $STATE"
    exit 0
fi
system_restore_mount
log "preuninstall ok - back to stock"
exit 0
