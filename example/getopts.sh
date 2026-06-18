#!/bin/bash
while getopts ":a:b:c" opt; do
 case $opt in
   a)
     echo "选项 -a 的参数值为: $OPTARG"
     ;;
   b)
     echo "选项 -b 的参数值为: $OPTARG"
     ;;
   c)
     echo "选项 -c 被指定"
     ;;
   \?)
     echo "无效选项: -$OPTARG"
     ;;
   :)
     echo "选项 -$OPTARG 需要一个参数"
     ;;
 esac
done
# 处理除选项外的参数
shift $((OPTIND -1))
echo "其他参数: $@"