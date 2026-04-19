
ignore-failure() {
    return 0
}


device-exists() {
    ALL_DEVICES=`lsblk -pnlo NAME`

    for dev in $ALL_DEVICES
    do
        if [[ $WIN_PARTITION == $dev ]]
        then
            return 0
        fi
    done
    return 1
}


check-preconditions() {
    RETVAL=0

    if  [[ $(id -u) -ne 0 ]]
    then
        echo 'ERROR: Lacking root permissions'
        echo 'This script must be run with root privileges'
        echo ''
        RETVAL=1
    fi

    if [[ $WIN_DEBLOAT_ENABLED == true ]] && ! device-exists
    then
        echo "ERROR: Device $WIN_PARTITION not found."
        echo "Use lsblk to list available devices and try again."
        echo ""
        RETVAL=1
    fi

    if [[ $LIFE_DEBLOAT == true ]]
    then
        if ! command -v mkfs.reiser4 &> /dev/null
        then
            echo 'ERROR: mkfs.reiser4 not found.'
            echo 'Please make sure your kernel is compiled with support for Reiser4,'
            echo 'and that you have the reiser4 userspace programs installed'
            echo 'and available on your $PATH'
            echo ''
            RETVAL=1
        fi
    fi

    if [[ $RETVAL -ne 0 ]]
    then
        echo 'Errors encountered, cannot finish operation'
        echo 'Exiting...'
        exit $RETVAL
    fi
}
