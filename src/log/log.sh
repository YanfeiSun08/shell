#!/bin/bash 
 
#日志级别 all=0 ,trace-1,debug-2, info-3, warn-4, error-5, fatal-6, off-7 ‌FATAL（致命
readonly LOG_ALL=0
readonly LOG_TRACE=1
readonly LOG_DEBUG=2
readonly LOG_INFO=3
readonly LOG_WARN=4
readonly LOG_ERROR=5
readonly LOG_FATAL=6
readonly LOG_OFF=7

LOG_LEVEL=${LOG_INFO}

#日志文件
LOG_PATH=""
LOG_FILE="log.txt"
LOG_BASH=1
end=' '

function is_number() {
    local re='^[+-]?[0-9]+([.][0-9]+)?$'
    [[ $1 =~ $re ]]
}


cleanup_log_file() {
    local log_file="$1"
    local max_size="${2:-524288}"  # 默认512KB

    log_debug "$max_size" $LINENO

    # tmp=${basename "$log_file"}
    # bak="${file_name%%.}"
    
    if [ -f "$log_file" ]; then
        # 获取文件大小（兼容不同系统）
        local file_size=$(wc -c < "$log_file" 2>/dev/null || ls -l "$log_file" | awk '{print $5}')
        if [ "$file_size" -gt "$max_size" ]; then
            log_info "name:${log_path},${log_exte}" $LINENO
            local log_path="${log_file%.*}"
            local log_exte="${log_file##*.}"
            mv "$log_file" "${log_path}_$(date '+%Y%m%d_%H%M%S').${log_exte}"
            > "$log_file"
        fi
    fi

# 多行注释内容
:<<EOF
    echo "" | tee -a "$log_file"
    echo "====== arguments ======" | tee -a "$log_file"
    echo "mkbin: $mkbin; mktar: $mktar; arch: $arch; plat: $plat; ch: $ch; src_path: $src_path; " | tee -a "$log_file"
    echo "fb_src: $fb_src; fb_obj: $fb_obj;" | tee -a "$log_file"
    echo "prj_ufb_path: $prj_ufb_path;" | tee -a "$log_file"
    echo "tar_path: $tar_path;" | tee -a "$log_file"
    echo "prj_name: $prj_name" | tee -a "$log_file"
    echo "=======================" | tee -a "$log_file"
EOF

}

function log_space() {
    echo -e "" >> $LOG_FILE
}

#详细日志 
function log_trace(){ 
    # args=$@
    for arg in "$@"; do if is_number $arg ; then end=$arg ; fi ;done
    local content="$(date '+%Y-%m-%d %H:%M:%S') [TRACE] <func:${FUNCNAME[1]},line:$end> $@" 
    [ $LOG_LEVEL -le 1 ] && echo -e $content >> $LOG_FILE &&
    [ $LOG_BASH  -eq 1 ] && echo -e "\033[32m" ${content} "\033[0m" 
} 

#调试日志 
function log_debug(){ 
    is_number ${@: -1} && end=${@: -1}
    local content="$(date '+%Y-%m-%d %H:%M:%S') [DEBUG] <func:${FUNCNAME[1]},line:$end> $@" 
    [ $LOG_LEVEL -le 2 ] && echo -e $content >> $LOG_FILE  &&
    [ $LOG_BASH  -eq 1 ] && echo -e "\033[32m" ${content} "\033[0m" 
} 

#信息日志 
function log_info(){
    # last_arg="${@: -1}"
    # if is_number ${@: -1} ; then end=${@: -1} ; fi 
    is_number ${@: -1} && end=${@: -1}  

    local content="$(date '+%Y-%m-%d %H:%M:%S') [INFO ] <func:${FUNCNAME[1]},line:$end> $@" 
    [ $LOG_LEVEL -le 3 ] && echo -e $content >> $LOG_FILE &&
    [ $LOG_BASH  -eq 1 ] && echo -e "\033[32m" ${content} "\033[0m" 
} 

#警告日志 
function log_warn(){ 
    is_number ${@: -1} && end=${@: -1}
    local content="$(date '+%Y-%m-%d %H:%M:%S') [WARN ] <func:${FUNCNAME[1]},line:$end> $@" 
    [ $LOG_LEVEL -le 4 ] && echo $content >> $LOG_FILE &&
    [ $LOG_BASH  -eq 1 ] && echo -e "\033[33m" ${content} "\033[0m" 
} 

#错误日志 
function log_err(){ 
    for arg in "$@"; do if is_number $arg ; then end=$arg ; fi ;done
    local content="$(date '+%Y-%m-%d %H:%M:%S') [ERROR] <func:${FUNCNAME[1]},line:$end> $@" 
    [ $LOG_LEVEL -le 5 ] && echo $content >> $LOG_FILE &&
    [ $LOG_BASH  -eq 1 ] && echo -e "\033[31m" ${content} "\033[0m" 
} 

#致命日志 
function log_fatal(){ 
    for arg in "$@"; do if is_number $arg ; then end=$arg ; fi ;done
    local content="$(date '+%Y-%m-%d %H:%M:%S') [FATAL] <func:${FUNCNAME[1]},line:$end> $@" 
    [ $LOG_LEVEL -le 6 ] && echo $content >> $LOG_FILE &&
    [ $LOG_BASH  -eq 1 ] && echo -e  "\033[32m" ${content} "\033[0m" 
} 
