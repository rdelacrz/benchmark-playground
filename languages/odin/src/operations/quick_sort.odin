package operations

@(private="file")
partition :: proc(arr: []$T, compare_to: proc(a, b: T) -> int) -> (int) {
	length := len(arr)
	pivot := length - 1
	store_index := 0

	for i in 0..<pivot {
		if compare_to(arr[i], arr[pivot]) < 0 {
			arr[i], arr[store_index] = arr[store_index], arr[i]
			store_index += 1
		}
	}
	arr[store_index], arr[pivot] = arr[pivot], arr[store_index]

	return store_index
}

quick_sort :: proc(arr: []$T, compare_to: proc(a, b: T) -> int) {
	if len(arr) > 1 {
		pivot := partition(arr, compare_to)
		quick_sort(arr[:pivot], compare_to)
		quick_sort(arr[pivot + 1:], compare_to)
	}

}
