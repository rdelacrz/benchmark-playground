package benchmarkers_impl

import "core:fmt"
import "core:os"
import "core:slice"

import types "../types"
import "../../operations"
import "../../utils"

QuickSortInputContext :: distinct types.BenchmarkerInputContext([]string)

parse_quick_sort_input_file :: proc($C: typeid, input_file: string) -> (C, types.Benchmarker_Error)
	where C == QuickSortInputContext {
	data, err := os.read_entire_file(input_file, context.allocator)
	if err != nil {
		fmt.eprintfln("Failed to read file: %v", err)
		return {}, .Benchmarker_Input_Read_Error
	}
	defer delete(data)

	arr, parse_err := utils.read_data_array(string, data)
	if parse_err != .None {
		fmt.eprintfln("Failed to parse file data as an array of strings: %v", parse_err)
		return {}, .Benchmarker_Invalid_Input_Error
	}

	return C{operation_input = arr}, .None
}

clone_quick_sort_input_context :: proc($C: typeid, input_context: C) -> (C, types.Benchmarker_Error)
	where C == QuickSortInputContext {
	input, err := slice.clone(input_context.operation_input)
	if err != nil {
		fmt.eprintfln("Failed to clone QuickSort input: %v", err)
		return {}, .Benchmarker_Clone_Input_Error
	}
	return C{operation_input = input}, .None
}

perform_quick_sort_operation :: proc($C: typeid, input: C) -> types.Benchmarker_Error
	where C == QuickSortInputContext {
	operations.quick_sort(input.operation_input, utils.string_compare_to)
	return .None
}

clean_up_quick_sort_clone :: proc($C: typeid, input_context: C) where C == QuickSortInputContext {
	delete(input_context.operation_input)
}

clean_up_quick_sort_input_context :: proc($C: typeid, input_context: C) where C == QuickSortInputContext {
	for s in input_context.operation_input {
		delete(s)
	}
	delete(input_context.operation_input)
}
