package main
import "core:os"
import "core:strings"
import "core:fmt"
import "core:strconv"
import "core:slice"




read_file_by_lines_in_whole :: proc(filepath: string, list: ^map[int]int) {
	data, err := os.read_entire_file(filepath, context.allocator)
	if err != nil {
		// could not read file
		return
	}
	defer delete(data, context.allocator)

	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		// process linei
		id, ok := strconv.parse_int(line)
		//fmt.println(id)
		// if id in list^ {
		// 	list^[id] += 1
		// } else {
		// 	list^[id] = 1
		// }
		// equivalent, as the value of a missing key is automatically zero in odin
		list^[id] += 1
	}
}

main :: proc() {
	list := make(map[int]int)
	defer delete(list)
	
	read_file_by_lines_in_whole("input.txt", &list)
	//fmt.println(list)
	//for k, v in list{
	//	fmt.println("id", k, "occurences", v)
//	}

	entries, ok := slice.map_entries(list)
	
	slice.sort_by(entries, proc(a, b: slice.Map_Entry(int, int)) -> bool {
		return a.value > b.value // highest first
	})
	
	for e in entries{
		fmt.println("id", e.key, "occurences", e.value)
	}
	fmt.println(entries[0].key * entries[1].key * entries[2].key )

	// part two
	l := len(entries)
	fmt.println(entries[l-1].key * entries[l-2].key * entries[l-3].key )
}
