package utils

import "core:strings"

string_compare_to :: proc(a, b: string) -> int {
	return strings.compare(a, b)
}
