#!/bin/bash
#
# 20260612
CurDir="$(dirname $0)"
source ./src/color.sh

echo -e "${BBlack}${On_Green} ----------------------------------------- ${Color_Off}"
echo $CurDir

version="0.0.1"
current_datetime=$(date "+%Y%m%d_%H%M%S")


# 多行注释内容
:<<EOF
注释内容...
注释内容...
注释内容...
EOF

# build.sh config | build | app | run
# build.sh -v --version 

help(){
    echo "Usage: $0 <command> <input_file> <output_file> [options]"
    echo "Commands:"
    echo " config "
    echo " build "
    echo time:$current_datetime 
    version
}

config() {
    echo config $current_datetime
    echo $0 $1 $2 $3
}

build() {
    echo build $current_datetime
}

run() {
    echo run $current_datetime
}

all() {
    echo all
    echo name robot_"$current_datetime"
}

version(){
    echo $0 version $version
}

echo "Shell 传递参数实例！";
echo "所有参数: $@"
echo "所有参数合并: $*"
echo $#
echo "-- \$* 演示 ---"
for i in "$*"; do
    echo $i
done

echo "-- \$@ 演示 ---"
for i in "$@"; do
    echo $i
done

echo "执行的文件名：$0";
echo "第一个参数为：$1";
echo "第二个参数为：$2";
echo "第三个参数为：$3";
echo shell $0 $1 $2 $3

case "$1" in
    config)
        echo $2
        config $2
        ;;
    cnc)
	    build 
	    ;;
    plc)
	    run
	    ;;
    api)
        app
        ;;
    server)
        server
        ;;
    help)
        help
        ;;  
    *)
  	help
  	exit 1
esac

exit 0
