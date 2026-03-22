package aaaa

import "core:fmt"
import "core:mem"
import "core:slice"

main :: proc() {
	track: mem.Tracking_Allocator
	mem.tracking_allocator_init(&track, context.allocator)
	context.allocator = mem.tracking_allocator(&track)


	defer {
		if len(track.allocation_map) > 0 {
			fmt.eprintf("=== %v allocations not freed: ===\n", len(track.allocation_map))
			for _, entry in track.allocation_map {
				fmt.eprintf("- %v bytes @ %v\n", entry.size, entry.location)
			}
		}
		mem.tracking_allocator_destroy(&track)
	}

	// fibonaccis := [6]int{0, 1, 1, 2, 3, 5}
	// s: []int = fibonaccis[1:4] // creates a slice which includes elements 1 through 3
	// fmt.println(s) // 1, 1, 2
	// b := make([]f32, 5)
	// delete(a)
	// delete(a)

	m := sliceTest()
	fmt.println(m)

}

sliceTest :: proc() -> (n: []int) {
	a := [3]int{3, 4, 5}
	n = slice.clone(a[:])
	return
}
