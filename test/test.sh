#!/bin/bash
#
# 20260612

######################################
pwd_path=$PWD
home_path=$HOME

################## log ###############

source ./src/log/log.sh


LOG_LEVEL=0
LOG_BASH=1

source ./src/color.sh
source ./src/version.sh
source ./src/proc.sh 
source ./src/usage.sh

source ./src/help/opt_help.sh
source ./src/help/help.sh

source ./src/cmd/log.sh
source ./src/cmd/test.sh

declare -r test_version='0.0.1'
declare -r startdir="$(pwd -P)"

tmp=$0
# echo "${${tmp%.*}##*/}"
name="${tmp%.*}"
tmp="${name##*/}"

LOG_FILE=./log/log_${tmp}.txt 
log_info "log file: ${LOG_FILE}" $LINENO
cleanup_log_file ${LOG_FILE}

log_space
log_info "---------$0 start--------" $LINENO
log_info "Shell: $0 $@ " $LINENO
log_info "pwd: $pwd_path, home: $home_path $_" $LINENO 


# 获取当前语言环境
LANG=${LANG%%_*}
lang=0

# 根据语言设置提示信息
case "$LANG" in  
    zh) lang=1  
    ;;  
    en|*) lang=0
    ;;
esac
# 输出信息
log_info "lang: ${LANG} ${lang}" $LINENO




args=$@
if [ ${args:0:1} != '-' ] ;then

## Command 
    # log_info "Command: $@ " $LINENO ;

    case "$1" in
        log ) log_info "Command: log, arg: $@" $LINENO; log $@
        ;;
        test ) log_info "Command: test, arg: $2" $LINENO; cmd_test $@
        ;;
        language ) language $2 
        ;;
        version ) version 
        ;;
        help ) if [ -n "$2" ] ;then log_info "Command: help, arg: $@" $LINENO  ; shift 2; else log_info "Command: help, no arg" $LINENO ; shift; fi
            # help $2
        ;;  
        *) help ;log_err "未定义命令:$@" $LINENO 
  	    exit 1
    esac

else 

## options
    log_debug "Option:$@"
    ARGS=$(getopt -o Vhdl:ab:c:: --long along,blong:,clong:: -n '$0' -- "$@")
    [ $? -ne 0 ] && log_err $LINENO "无效的选项 $@"  && exit 1
    eval set -- "$ARGS"

    log_info "option $0 $ARGS" $LINENO 

    while true; do
        case "$1" in
            -a|--along ) option a; 
        shift ;;
            -b|--blong ) option b $2;  
        shift 2 ;;
            -c|--clong ) [ -n "$2" ] && echo "Option c, arg: $2" || echo "Option c, no arg"; 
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

fi

proc

#help

log_info "--------$0 end --------" $LINENO 
log_space

# while true; do ./test.sh test;  done


exit 0