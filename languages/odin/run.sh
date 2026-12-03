#!/bin/sh
#
# Example: ./run.sh -i ../../inputs/random_string_list.json -o QuickSort -c 1000
exec "$(dirname "$0")/target/release/odin_benchmarker_runner.bin" "$@"
