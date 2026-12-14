#+feature dynamic-literals
package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:testing"

main :: proc() {
	filename := "day02/input.txt"
	input, err := os.read_entire_file(filename, context.allocator)
	if err != nil {
		fmt.eprintln("failed to read file", err)
		return
	}
	defer delete(input, context.allocator)

	fmt.println("part 1: ", part1(strings.trim_space(string(input))))
}


part1 :: proc(program: string) -> uint {
	position: uint = 1

	color_to_pos := map[rune]uint {
		'r' = 1,
		'o' = 2,
		'y' = 3,
		'g' = 4,
		'b' = 5,
		'v' = 6,
	}

	defer delete(color_to_pos)

	for c in program {
		pos := color_to_pos[c]
		rel_pos := position % 6
		if rel_pos == pos {
			// r, r -> 6
			position += 6
		} else if rel_pos < pos {
			// r, o -> 1
			position += (pos - rel_pos)
		} else {
			// o, r ->
			position += (6 - rel_pos) + pos
		}
	}

	return position - 1
}


@(test)
test_part1 :: proc(t: ^testing.T) {

	TA :: struct {
		program:           string,
		expected_distance: uint,
	}

	tas: []TA = {
		{program = "obbvb", expected_distance = 16},
		{program = "roygbv", expected_distance = 11},
		{program = "vbgyor", expected_distance = 30},
		{program = "vvvvvv", expected_distance = 35},
	}

	for ta in tas {
		res := part1(ta.program)
		testing.expect(t, res == ta.expected_distance)
	}
}
