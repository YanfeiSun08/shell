#!/bin/bash
#
# 20260612

# 参数
DEBUG=0

## 脚本的帮助信息
docs="Usage: \
    \n\tbash $0 [options] \
    \nOptions: \
    \n\t-N NAME: your name, required\
    \n\t-a AGE: your age, required\
    \n\t-v: verbose mode, optional\
    \nExample: \
    \n\t bash $0 -N balabala -a 24 "

## 
version="0.0.1"

usage() {
    echo -e $docs 
}

help(){
    echo "Usage: $0 <command> <input_file> <output_file> [options]"
}

version() {
    echo $0 version $version 
    echo 
}

get_opt(){
    if [ $DEBUG -eq 1 ] ;then 
    echo get_opt $@

    for arg in "$@"; do
    echo "参数：$arg"
    done

    fi

    ARGS=$(getopt -o ab:vhc:: --long alpha,bravo:,version,charlie:: -n 'example' -- "$@") 
    [ $? != 0 ] && exit 1 
    eval set -- "$ARGS"

    while true; do
        case "$1" in
            -a|--alpha) echo "Alpha"; shift ;;
            -b|--bravo) echo "Bravo 参数：$2"; shift 2 ;;
            -c|--charlie)
                [ -n "$2" ] && echo "Charlie 参数：$2" || echo "Charlie 无参数"
            shift 2 ;;
            -v|--version) version; shift;;
            -h|--help) help; shift;;
            --) shift; break ;;
            *) exit 1 ;;
        esac
    done
    # 处理剩余参数
    for arg in "$@"; do
        echo "Processing $arg"
    done

    exit 0
}

get_arg(){
    if [ $DEBUG -eq 1 ] ;then 
        echo get_arg $@

        for arg in "$@"; do
            echo "参数：$arg"
        done
    fi

    case "$1" in
        help)
            help
            ;;  
        *)
  	    help
  	    exit 1
    esac
    exit 0
}

arg_info(){
    echo "参数个数: $#"
    echo "所有参数: $@"
    echo "所有参数合并: $*"

    echo "-- \$* 演示 ---"
    for i in "$*"; do
        echo $i
    done

    echo "-- \$@ 演示 ---"
    for i in "$@"; do
        echo $i
    done
}

if [ $DEBUG -eq 1 ] ;then 
    arg_info $@
fi

if [ $# -eq 0 ] ; then 
    usage;
    exit 1
fi

# 首个参数
arg1=$1
if [ ${arg1:0:1} == "-" ];
then
#-参数处理
    if [ $DEBUG -eq 1 ] ;then 
        echo opt
    fi
    get_opt $@
else
# 字符串参数处理
    if [ $DEBUG -eq 1 ] ;then 
        echo arg
    fi
    get_arg $@
fi


exit 0