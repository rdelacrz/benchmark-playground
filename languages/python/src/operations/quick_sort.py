"""
Contains implementation of QuickSort.
"""

def quick_sort(arr: list[int], low: int, high: int):
    """Sort a range in place using integer index bounds.

    Args:
        arr: List of values to sort.
        low: First index in the range, inclusive.
        high: Last index in the range, inclusive.

    Returns:
        The same list with the specified range sorted.
    """
    if low < high:
        pivot_index = partition(arr, low, high)
        quick_sort(arr, low, pivot_index - 1)
        quick_sort(arr, pivot_index + 1, high)

    return arr

def partition(arr: list[int], low: int, high: int) -> int:
    """Partition by value, comparing the benchmark's elements lexicographically.

    Args:
        arr: List to partition in place.
        low: First index in the range, inclusive.
        high: Index of the pivot and last item in the range.

    Returns:
        The pivot's index after partitioning.
    """
    pivot_value = arr[high]     # Last element is pivot
    i = low - 1     # Index of smaller element

    for j in range(low, high):
        if arr[j] < pivot_value:
            i += 1
            arr[i], arr[j] = arr[j], arr[i]

    i += 1
    arr[i], arr[high] = pivot_value, arr[i]
    return i
