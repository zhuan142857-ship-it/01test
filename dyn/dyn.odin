package a

import "core:fmt"
import "core:mem"

main :: proc() {
	dyn1: [dynamic]int
	append(&dyn1, 3)
	append(&dyn1, 3)
	append(&dyn1, 3)

	// clear(&dyn1)
	mem.zero_slice(dyn1[:])
	fmt.println(dyn1[:])
	fmt.println(len(dyn1))
	fmt.println(cap(dyn1))
}
