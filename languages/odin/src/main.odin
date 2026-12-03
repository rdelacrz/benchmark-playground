package main

import "core:flags"
import "core:fmt"
import "core:os"
import "core:slice"

import "benchmarkers"

Options :: struct {
	operation:  string `args:"required" usage:"Operation to benchmark (-o): QuickSort."`,
	input_file: string `args:"required" usage:"Path to the input JSON file (-i)."`,
	count:      u32    `usage:"Number of executions (-c; default: 1000)."`,
}

main :: proc() {
	opts := Options{count = 1000}

	args := slice.clone(os.args, context.temp_allocator)
	for i := 1; i < len(args); i += 1 {
		switch args[i] {
		case "-o", "--operation": args[i] = "--operation"
		case "-i", "--inputfile", "--input_file", "--input-file": args[i] = "--input-file"
		case "-c", "--count": args[i] = "--count"
		case: continue
		}
		i += 1
	}
	flags.parse_or_exit(&opts, args, .Unix)

	total_ns, err := benchmarkers.run_benchmark(opts.operation, opts.input_file, opts.count)
	if err != .None {
		fmt.eprintfln("Cannot benchmark %q: %v", opts.operation, err)
		os.exit(1)
	}
	fmt.printfln("Odin's %s execution time (over %d loops): %.6f ms", opts.operation, opts.count, f64(total_ns) / 1_000_000)
}
