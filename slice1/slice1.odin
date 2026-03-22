package a

import "core:fmt"

main :: proc() {
	slice1 := make([]int, 10)

	slice2 := make([]int, 3)
	slice2[2] = 1

	copy(slice1[4:], slice2)
	fmt.println(slice1)
}
