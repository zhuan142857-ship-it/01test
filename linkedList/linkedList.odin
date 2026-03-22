package a

import "core:container/intrusive/list"
import "core:fmt"


My_String :: struct {
	node:  list.Node, // 链表节点
	value: string, // 你的数据
}

main :: proc() {
	l: list.List

	one := My_String {
		value = "Hello",
	}
	two := My_String {
		value = "World",
	}

	// 添加到链表
	list.push_back(&l, &one.node)
	list.push_back(&l, &two.node)

	// 遍历
	iter := list.iterator_head(l, My_String, "node")
	for s in list.iterate_next(&iter) {
		fmt.println(s.value)
	}
}
