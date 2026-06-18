#!/bin/bash

LANGUAGE=0

function language() {
    log_debug "func: ${FUNCNAME}, args : $@"

    arg1=$1
    if [ ${arg1:0:1} == '=' ]; then 
        arg1=${arg1:1}
    fi
    # echo $arg1

    if  [ $arg1 == 'ch' ]; then
        echo "中文"
        LANGUAGE=1
    elif [ $arg1 == 'en' ]; then
        echo "english"
        LANGUAGE=0
    else
        echo $1
    fi
    echo "LANGUAGE = $LANGUAGE"
}