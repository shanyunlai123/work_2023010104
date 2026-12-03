#!/usr/bin/env bash
set -euo pipefail

task_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="$task_dir/results/generated"
mkdir -p "$build_dir"
g++ -std=c++17 -Wall -Wextra -Wpedantic "$task_dir/src/hello.cpp" -o "$build_dir/hello"
"$build_dir/hello"
