#+feature dynamic-literals
package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:testing"

color_to_pos := map[rune]uint {
	'r' = 1,
	'o' = 2,
	'y' = 3,
	'g' = 4,
	'b' = 5,
	'v' = 6,
}

main :: proc() {
	defer delete(color_to_pos)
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

	for c in program {
		pos := color_to_pos[c]
		rel_pos := position % 6
		step := count_distance(rel_pos, c)
		position += step
	}

	return position - 1
}


part2 :: proc(program: string) -> uint {
	position: uint = 1

	return position - 1
}

count_distance :: proc(origin: uint, target: rune) -> uint {
	// ori := color_to_pos[origin]
	ori := origin
	tar := color_to_pos[target]
	if ori == tar {
		// r, r -> 6
		return 6
	} else if ori < tar {
		// r, o -> 1
		return tar - ori
	} else {
		// o, r ->
		return (6 - ori) + tar
	}
}

@(test)
test_count_distance :: proc(t: ^testing.T) {
	TA :: struct {
		origin:   uint,
		target:   rune,
		expected: uint,
	}

	tas := []TA {
		{origin = 1, target = 'o', expected = 1},
		{origin = 1, target = 'y', expected = 2},
		{origin = 2, target = 'r', expected = 5},
		{origin = 1, target = 'r', expected = 6},
	}

	for ta in tas {
		res := count_distance(ta.origin, ta.target)
		testing.expect(t, res == ta.expected)
	}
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
