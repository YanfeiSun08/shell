#!/bin/bash

function error() {
    log_debug "file:${},func: ${FUNCNAME}, args: $@"
    echo "error()"
    echo "$@"
}