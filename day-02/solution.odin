package main
import "core:os"
import "core:strings"
import "core:fmt"
import "core:strconv"
import "core:slice"

calc_distance :: proc(start: u8, end: u8, rules: map[u8]u8) -> int {
	if start == end {
		return 6
	}
	it := rules[start]
	for i in 1..=6 {
		//fmt.println(start, end, it)
		if it != end {
			it = rules[it]
		}
		else {
		 	return i
		}
	}
	return 0
}

calc_total_distance :: proc(path: string, rules: map[u8]u8) -> int{
	// tiles in the path are spaced in order
	// red, orange, yellow, green, blue, violet -> red ...
	// d = 1 between colors, red -> red is d = 6
	// in u8:
	// r - 114, o - 111, y - 121, g - 103, b - 98, v - 118
	count := 0
	for i in 0..<len(path)-2{
		j := i+1
		count +=calc_distance(path[i], path[j], rules)
	}
	return count
}

max_out_distance :: proc(path: ^string, rules: map[u8]u8) -> int{
	start = 'r'
	for i=0, i < len(path), i++{
		// TODO
	}
}

main :: proc() {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		// could not read file
		return
	}
	rules := make(map[u8]u8)
	rules['r'] = 'o'
	rules['o'] = 'y'
	rules['y'] = 'g'
	rules['g'] = 'b'
	rules['b'] = 'v'
	rules['v'] = 'r'
	path, e := strings.concatenate({"r", string(data)})
	if e != nil {
		return
	}
	defer delete(path)
	//path = "roygbvr"
	//fmt.println(path)
	fmt.println(calc_total_distance(path, rules))
}
