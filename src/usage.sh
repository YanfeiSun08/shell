#!/bin/bash

## 脚本的帮助信息
usage_en="Usage: \\n\tbash $0 [options] \
    \n\t [-v | --version] [-h | --help] \\n\t <command> [<args>]
    \nOptions: \
    \n\t -v | --version \t: version \\n\t -h | --help \t\t: help\
    \nCommand: \
    \n\t version \t\t: version      \\n\t help    \t\t\t: help \
    \nExample: \
    \n\t bash $0 -h "

## 脚本的帮助信息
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