#!/bin/bash

# Initialize flags
release=true

# Parse command line arguments
while getopts "rd" opt; do
  case $opt in
    d)
      release=false
      ;;
    *)
      echo "Usage: $0 [-d]"
      exit 1
      ;;
  esac
done

# Run the appropriate cmake command based on the flags
if [ $release == true ]; then
  echo "Building Release target..."
  mkdir -p ./target/release
  odin build src -out:target/release/odin_benchmarker_runner.bin -o:aggressive -no-bounds-check -microarch:native -lto:thin
else
  echo "Building Debug target..."
  mkdir -p ./target/debug
  odin build src -out:target/debug/odin_benchmarker_runner.bin
fi
