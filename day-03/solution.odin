package main
import "core:os"
import "core:strings"
import "core:fmt"

main :: proc() {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		// could not read file
		return
	}
	it := string(data)
	fmt.println(it)
}
