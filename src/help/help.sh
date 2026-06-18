#!/bin/bash

function help() {
    log_debug "args: $@" $LINENO 
    # echo "file:$0,func:${FUNCNAME[]},line:$LINENO,"
    # echo "help"
}

function help_arg(){
    log_debug "func: ${FUNCNAME[0]}, args: $@" $LINENO 
}