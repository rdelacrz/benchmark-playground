package utils

import "core:encoding/json"

Data_Array_Read_Error :: enum {
    None = 0,
    Invalid_Array_Format_Error,
    Invalid_Data_Type_Error,
}

read_data_array :: proc($T: typeid, data: []byte) -> (array: []T, error: Data_Array_Read_Error) {
    if !json.is_valid(data, .JSON) {
        return nil, .Invalid_Array_Format_Error
    }
    value, err := json.parse(data, .JSON, parse_integers = true)
    if err != .None {
        return nil, .Invalid_Array_Format_Error
    }
    arr, ok := value.(json.Array)
    if !ok {
        json.destroy_value(value)
        return nil, .Invalid_Array_Format_Error
    }

    array = make([]T, len(arr))
    for element, i in arr {
        item, matches := element.(T)
        if !matches {
            delete(array)
            json.destroy_value(value)
            return nil, .Invalid_Data_Type_Error
        }
        array[i] = item
    }
    // The caller owns the elements now; release only the JSON array's backing storage.
    delete(arr)
    return array, .None
}
