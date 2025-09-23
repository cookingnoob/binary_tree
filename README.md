# Balanced Binary Search Tree

## Overview
This project implements a **Balanced Search Tree (BST)** 

It can insert, delete, search nodes, it has traversal algorithms and methods balancing the tree

This project is an assigment for **The Odin Project Ruby curriculum**

---

## Features
- **Node class** it has data, left and right attributes
- **Tree class** it has methods for:
  - Build a balanced tree from an array of integers
  - Insert or delete a Node
  - Find a Node
  - Level order traversal (Breadth First Search)
  - Inorder, preorder and postorder Depth First Search traversal
  - Calculate the depth and height of a Node
  - Checks if a tree is balanced
  - Rebalances an unbalanced tree
  - Has a #pretty_print provided by the assigment

---

## Requirements
I coded with Ruby 3.4.2

```ruby
tree = Tree.new(Array.new(15) { rand(1..100) })
tree.pretty_print

puts "Balanced? #{tree.balanced?}"

puts "Level-order: #{tree.level_order}"
puts "Preorder: #{tree.preorder(tree.root)}"
puts "Postorder: #{tree.postorder(tree.root)}"
puts "Inorder: #{tree.inorder(tree.root)}"

# Unbalance the tree
tree.insert(tree.root, 105)
tree.insert(tree.root, 130)
tree.insert(tree.root, 7000)

puts "Balanced? #{tree.balanced?}" # => false

# Rebalance
tree.rebalance
puts "Balanced? #{tree.balanced?}" # => true

tree.pretty_print
```

---
 
## Credits
- This project idea is from [The Odin Project]([url](https://www.theodinproject.com/lessons/ruby-binary-search-trees))
- Code implementation and additional research by me.
