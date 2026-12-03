package benchmarkers

import "core:time"
import "impl"
import types "types"

Benchmarker_Error :: types.Benchmarker_Error
BenchmarkerInputContext :: types.BenchmarkerInputContext
QuickSortInputContext :: impl.QuickSortInputContext

// Explicitly overloaded procedures for benchmarker logic
// See: https://odin-lang.org/docs/overview/#explicit-procedure-overloading

parse_input_file :: proc {
	impl.parse_quick_sort_input_file
}

clone_input_context :: proc {
	impl.clone_quick_sort_input_context
}

perform_operation :: proc {
	impl.perform_quick_sort_operation
}

clean_up_input_context :: proc {
	impl.clean_up_quick_sort_input_context
}

clean_up_cloned_input_context :: proc {
	impl.clean_up_quick_sort_clone
}

// Each variant keeps its concrete type for the runner
BenchmarkerContext :: union {QuickSortInputContext}

create_benchmarker :: proc(operation, input_file: string) -> (BenchmarkerContext, Benchmarker_Error) {
	switch operation {
	case "QuickSort":
		ctx, err := parse_input_file(QuickSortInputContext, input_file)
		if err != .None {
			return nil, err
		}
		return ctx, .None
	case:
		return nil, .Benchmarker_Unknown_Operation_Error
	}
}

run_benchmark :: proc(operation, input_file: string, count: u32) -> (total_ns: i64, err: Benchmarker_Error) {
	bench := create_benchmarker(operation, input_file) or_return
	switch ctx in bench {
	case QuickSortInputContext:
		defer clean_up_input_context(type_of(ctx), ctx)
		results, run_err := get_operation_execution_results(ctx, count)
		defer delete(results)
		if run_err != .None {
			return 0, run_err
		}
		for elapsed in results {
			total_ns += elapsed
		}
	}
	return total_ns, .None
}

// Common functions

get_operation_execution_time :: proc(ctx: $C) -> (i64, Benchmarker_Error) {
	ctx_clone, err := clone_input_context(C, ctx)
	if err != .None {
		return 0, err
	}
	defer clean_up_cloned_input_context(C, ctx_clone)

	start_time := time.tick_now()
	err = perform_operation(C, ctx_clone)
	elapsed := time.duration_nanoseconds(time.tick_since(start_time))
	return elapsed, err
}

get_operation_execution_results :: proc(ctx: $C, execution_count: u32) -> ([]i64, Benchmarker_Error) {
	results := make([]i64, execution_count)
	for i in 0..<execution_count {
		elapsed, err := get_operation_execution_time(ctx)
		if err != .None {
			return results[:i], err
		}
		results[i] = elapsed
	}

	return results, .None
}
