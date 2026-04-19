
WIN_DEBLOAT_ENABLED=true


debloat-win() {
    umount $WIN_PARTITION --quiet || ignore-failure

    if [[ $LIFE_DEBLOAT == true ]]
    then
        mkfs.reiser4 $WIN_PARTITION
    else
        mkfs.ext4 $WIN_PARTITION
    fi
}

