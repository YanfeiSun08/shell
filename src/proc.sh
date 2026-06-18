#!/bin/bash

# source ./src/log.sh

# echo -e "proc s "

# log_debug "proc file:$0,func:${FUNCNAME},line:$LINENO,args: $@"


opt_a=0; opt_b=0; arg_b=''; opt_d=0;opt_c=0;opt_l=0;opt_v=0;opt_h=0

function proc() {
    log_debug "$(pwd)" $LINENO
    log_debug "file:$0,func:${FUNCNAME},line:$LINENO,args: $@" $LINENO
    log_info "test = $test" $LINENO
    log_info "opt_a = $opt_a opt_b = $opt_b arg_b = $arg_b opt_c = $opt_c" $LINENO
    log_info "opt_d = $opt_d opt_v = $opt_v opt_h = $opt_h" $LINENO
}

# echo -e "proc e "

function option() {
    log_debug "func: ${FUNCNAME}, args: $@" $LINENO
    # echo "Option $1 arg : $@ "
    log_debug "Option $1 arg : $@" $LINENO

    case "$1" in
        a) opt_a=1 
        ;;
        b) opt_b=1 ; arg_b=$2 
        ;;
        d) opt_d=1 ; DEBUG=1 
        ;;
        h) opt_h=1 ; help
        ;;
        v) opt_v=1 
        ;;
        *) help ; exit 1
        ;;
    esac
}