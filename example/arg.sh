#!/bin/bash
#
# 20260612

######################################
# 参数
DEBUG=0
LANGUAGE=0

## 版本信息
version="0.0.1"

pwd_path=$PWD
home_path=$HOME

################## log ###############

source ./src/log.sh
LOG_FILE=./log/log.txt 
LOG_LEVEL=${LOG_TRACE}
LOG_BASH=1
source ./src/color.sh



log_info "--------$0 start--------"
log_info "command: $0 $@"
log_info "pwd:$pwd_path home:$home_path"


opt_a=0; opt_b=0; arg_b=''; opt_d=0;opt_c=0;opt_l=0;opt_v=0;opt_h=0

## 脚本的帮助信息
usage_en="Usage: \\n\tbash $0 [options] \
    \n\t [-v | --version] [-h | --help] \\n\t <command> [<args>]
    \nOptions: \
    \n\t -v | --version \t: version \\n\t -h | --help \t\t: help\
    \nCommand: \
    \n\t version \t\t: version      \\n\t help    \t\t\t: help \
    \nExample: \
    \n\t bash $0 -h "

usage_ch="用法: \\n\tbash $0 [options] \
    \n\t [-V | --version] [-h | --help] [-l | --language =en/ch]    \\n\t <命令> [<参数>]\
    \n选项: \
    \n\t -d, --debug \t\t: 调试     \\n\t -l, --language \t: 语言\\n\
    \n\t -h, --help \t\t: 帮助信息  \\n\t -V, --version \t\t: 版本信息\
    \n命令: \
    \n\t debug \t\t\t: 调试         \\n\t language \t\t: 语言\\n\
    \n\t help  \t\t\t: 帮助信息     \\n\t version \t\t: 版本信息\
    \nExample: \
    \n\t bash $0 -h "

function usage() {
    echo -e "\\n$usage_en\\n"
}

function help() {
    log_debug "help() argv : $@"
    if [ $DEBUG -eq 1 ] ;then 
        echo 
        # echo "Usage: $0 <command> <input_file> <output_file> [options]"
    fi
    echo -e "\\n$usage_ch \\n"
}

function version() {
    # echo 
    echo $0 version $version 
    echo 
}

language() {
    
    if [ -n "$1" ] ; then 
        # echo "-n $1"
        echo language $@ $1
    fi

    if [ $# == 0 ]; then 
        echo $LANGUAGE
        exit 1
    fi

    arg1=$1
    if [ ${arg1:0:1} == '=' ]; then 
        arg1=${arg1:1}
    fi
    # echo $arg1

    if   [ $arg1 == 'ch' ]; then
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

function debug() {
    echo " debug() "
}

function error() {
    echo "error()"
    echo "$@"
}

function option() {

    # echo "Option $1 arg : $@ "
    log_debug "Option $1 arg : $@ "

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

function test() {
    if [ $DEBUG -eq 1 ] ;then 
        echo "test() argv : $@"
    fi
}

function proc() {
    if [ $DEBUG -eq 1 ] ;then 
        arg_info $args
        echo "test = $test"
        echo "opt_a = $opt_a opt_b = $opt_b arg_b = $arg_b opt_c = $opt_c"
        echo "opt_d = $opt_d opt_v = $opt_v opt_h = $opt_h"
    fi
    log_info "test = $test"
    log_info "opt_a = $opt_a opt_b = $opt_b arg_b = $arg_b opt_c = $opt_c"
    log_info "opt_d = $opt_d opt_v = $opt_v opt_h = $opt_h"
}

function arg_info(){
    echo 
    echo "所有参数: $@ 参数个数: $#"
    echo "所有参数合并: $*"
}

function help_arg(){
    log_info "fun: help_arg() arg: $@"
}

args=$@
[ ${args:0:1} != '-' ] && log_info "$args"

ARGS=$(getopt -o Vhdl:ab:c:: --long along,blong:,clong:: -n  'arg.sh' -- "$@")
[ $? -ne 0 ] && error $@ && exit 1
eval set -- "$ARGS"

while true; 
do
 case "$1" in
    -a|--along) option a; 
    shift ;;
    -b|--blong) option b $2;  
    shift 2 ;;
    -c|--clong) [ -n "$2" ] && echo "Option c, arg: $2" || echo "Option c, no arg"; 
    shift 2 ;;
    -d|--debug) option d; 
    shift ;;
    -l|--language) echo "Option l, arg: $2"; language $2; 
    shift 2 ;;
    -h|--help)  help;
    shift ;;
    -V|--version) version; 
    shift ;;
   --) shift; break ;;
   *) echo "Internal error"; log_err "Internal error"; exit 1 ;;
 esac
done

# 处理剩余参数
if [ $# -ne 0 ] ;then

    if [ $DEBUG -eq 1 ] ;then 
        echo "argc : $# ,argv : $@ " 
        for arg in "$@"; do
            echo "Proces $arg "
        done
    fi

    case "$1" in
        test) test $2 
        ;;
        language) language $2 
        ;;
        version) version
        ;;
        help) option h $2 ; help_arg $2
            # help $2
        ;;  
        *) help
  	    exit 1
    esac
fi


proc

log_info "--------$0 end --------"
exit 0