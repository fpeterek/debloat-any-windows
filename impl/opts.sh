
LIFE_DEBLOAT=false

WIN_PARTITION=$1

ARGS=$@
NUM_ARGS=$#


if [[ $NUM_ARGS -gt 0 ]]
then
    shift
fi


OPTIONS=$@
NUM_OPTS=$#


process-options() {
    for arg in $OPTIONS
    do
        if [[ $arg == "--life-debloat" ]]
        then
            LIFE_DEBLOAT=true
        fi
    done
}


process-options
