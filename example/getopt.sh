#!/bin/bash
version="0.0.1"

version() {
    echo version $version
}

check() {
    opt=$1
    arg=$2

    if [[ $arg =~ ^- ]] || [ ! $arg ]
    then
        echo "ERROR: $opt expects an corresponding argument" >&2
        usage
    fi
}

#!/bin/bash
ARGS=$(getopt -o ab:c:: --long along,blong:,clong:: -n '$0' -- "$@")
[ $? -ne 0 ] && exit 1
eval set -- "$ARGS"
while true; do
 case "$1" in
   -a|--along) echo "Option a"; shift ;;
   -b|--blong) echo "Option b, arg: $2"; shift 2 ;;
   -c|--clong)
     [ -n "$2" ] && echo "Option c, arg: $2" || echo "Option c, no arg"
     shift 2 ;;
   --) shift; break ;;
   *) echo "Internal error"; exit 1 ;;
 esac
done
# 处理剩余参数
for arg in "$@"; do
 echo "Processing $arg"
done
