#!/bin/bash

## 版本信息
version="0.0.1"

function version() {
    # echo 
    log_debug "file:$0,func:${FUNCNAME},line:$LINENO,args: $@"
    echo $0 version $version 
    echo 
}
