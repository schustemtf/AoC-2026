package main
import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
	data, err := os.read_entire_file("input.txt", context.allocator)
	if err != nil {
		// could not read file
		return
	}
	it := string(data)
	fmt.println(it)


	count_squares := 0
	for char, i in it {
		//if char == '\n' {
		//home	fmt.println(i)
		//}
		// -> Length of a "Line" in our "Forest" is 142
		if char == '#' {
			j := 0
			for tmp in it[i + 1:] {
				if tmp == '#' {
					pos := j + i + 1
					distance := (j + 1) * 142
					if pos + distance < len(it) &&
					   it[i + distance] == '#' &&
					   it[pos + distance] == '#' {
						count_squares += 1
						fmt.println(i, pos, distance)
					}
				}
				j += 1
			}
		}
	}
	fmt.println("Found ", count_squares, " real trees inside of the artifical mess")
}
