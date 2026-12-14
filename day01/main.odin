package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:testing"

main :: proc() {
	filename := "day01/input.txt"
	input := parse_input(filename)
	defer delete(input)

	fmt.println("part 1:", part1(input[:]))
	fmt.println("part 2:", part2(input[:]))
}

Entry :: struct {
	label: uint,
	count: int,
}

// takes in the input and get the 3 most common items
part1 :: proc(input: []uint) -> uint {
	entries := get_entries_count(input)
	defer delete(entries)

	result: uint = 1
	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		return a.count >= b.count
	})

	for e in entries[:3] {
		result *= e.label
	}

	return result
}

part2 :: proc(input: []uint) -> uint {
	entries := get_entries_count(input)
	defer delete(entries)
	result: uint = 1
	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		return a.count <= b.count
	})

	for e in entries[:3] {
		result *= e.label
	}

	return result
}

get_entries_count :: proc(input: []uint) -> []Entry {
	count_map := map[uint]int{}
	defer delete(count_map)
	for item in input {
		count_map[item] += 1
	}

	entries := make([dynamic]Entry, 0, len(count_map), context.allocator)
	for label, count in count_map {
		append(&entries, Entry{label, count})
	}

	return entries[:]
}

parse_input :: proc(filename: string) -> []uint {
	input, err := os.read_entire_file(filename, context.allocator)
	if err != nil {
		fmt.eprintln("failed to read file", err)
		return nil
	}
	defer delete(input, context.allocator)

	result := [dynamic]uint{}
	it := string(input)
	for line in strings.split_lines_after_iterator(&it) {
		trimmed := strings.trim_space(line)
		temp, ok := strconv.parse_uint(trimmed)
		if !ok {
			fmt.eprintln("failed to parse uint from line", trimmed)
			return nil
		}
		append(&result, temp)
	}

	return result[:]
}

@(test)
part1_test :: proc(t: ^testing.T) {
	fmt.eprintln("test part 1")
	test_filename := "day01/example.txt"
	items := parse_input(test_filename)
	defer delete(items)
	fmt.eprintln("len items:", len(items))
	testing.expect(t, len(items) == 21, "len of example input should be 21")

	testing.expect(t, part1(items[:]) == 186276, "example result should be 186276")
}

@(test)
part2_test :: proc(t: ^testing.T) {
	fmt.eprintln("test part 2")
	test_filename := "day01/example.txt"
	items := parse_input(test_filename)
	defer delete(items)
	fmt.eprintln("len items:", len(items))
	testing.expect(t, len(items) == 21, "len of example input should be 21")

	testing.expect(t, part2(items[:]) == 193050, "example result should be 193050")
}
