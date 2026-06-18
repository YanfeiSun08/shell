#!/bin/bash

startdir="$(pwd -P)"

function log_opt(){
    log_info "function: log, arg: $@" $LINENO
}

function log() {
    log_info "function: log, arg: $@" $LINENO

    [ $1 != "log" ] && log_warn "log 错误命令: $@" $LINENO && exit 1;
    [ $1 == "log" ] && shift

    log_opt $@

    ARGS=$(getopt -o Vhdl:ab:c:: --long along,blong:,clong:: -n 'arg.sh' -- "$@")
    [ $? -ne 0 ] && log_err "无效的选项 $@" $LINENO && exit 1
    eval set -- "$ARGS"

    log_info "log option: $ARGS" $LINENO

    while true; do
        case "$1" in
            -a|--along ) log_info "Command:log,Option a, no arg" $LINENO; # option a;
        shift ;;
            -b|--blong ) log_info "Command:log,Option a, arg: $2" $LINENO; # option b $2
        shift 2 ;;
            -c|--clong ) log_info "Command:log,Option c, arg: $2" $LINENO; 
            [ -n "$2" ] && echo "Option c, arg: $2" || echo "Option c, no arg"; 
        shift 2 ;;
            -d|--debug ) option d; 
        shift ;;
            -l|--language ) echo "Option l, arg: $2"; language $2; 
        shift 2 ;;
            -h|--help )  help;
        shift ;;
            -V|--version ) version; 
        shift ;;
        -- ) shift; break ;;
        *) echo "Internal error"; log_err $LINENO "Internal error"; exit 1 ;;
        esac
    done

    # 处理剩余参数
    if [ $# -ne 0 ] ;then
        log_info "剩余参数argc : $# ,argv : $@ " $LINENO
        for arg in "$@"; do
            log_info "Proces $arg " $LINENO
        done
    fi

}
