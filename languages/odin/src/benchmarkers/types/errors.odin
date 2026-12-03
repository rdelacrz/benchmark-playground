package benchmarker_types

Benchmarker_Error :: enum {
	None = 0,
	Benchmarker_Input_Read_Error,
	Benchmarker_Invalid_Input_Error,
	Benchmarker_Clone_Input_Error,
	Benchmarker_Operation_Error,
	Benchmarker_Unknown_Operation_Error,
}
