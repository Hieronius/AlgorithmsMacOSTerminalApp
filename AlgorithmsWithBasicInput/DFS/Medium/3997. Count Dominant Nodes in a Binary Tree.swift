//
//  3997. Count Dominant Nodes in a Binary Tree.swift
//  AlgorithmsWithBasicInput
//
//  Created by Арсентий Халимовский on 29.11.2026.
//

import Foundation

// MARK: Problem Name: 3997. Count Dominant Nodes in a Binary Tree
// MARK: Stats: 25.11.26 - 29.11.26 6h

// MARK: CODE HERE

class TreeNode {
	
	var val: Int
	var left: TreeNode?
	var right: TreeNode?
	
	init() {
		self.val = 0
		self.left = nil
		self.right = nil
	}
	
	init(val: Int) {
		self.val = val
		self.left = nil
		self.right = nil
	}
	
	init(
		val: Int,
		left: TreeNode?,
		right: TreeNode?
	) {
		self.val = val
		self.left = left
		self.right = right
	}
	
	init(_ val: Int) {
		self.val = val
		self.left = nil
		self.right = nil
	}
}

/// We use Node if it's not binary Tree, because other types can have multiple child notes when BinaryTreeNode can have only 2: left and right
class Node {
	var val: Int
	var children: [Node]
	init(_ val: Int) {
		self.val = val
		self.children = []
	}
}

// MARK: - Solution

class Solution {
	
	// MARK: Think about postorder with saving of the maxValue of the nodes below like (if current.val > node.val -> maxValue = current.val, else -> maxValue = node.val. stack.append(node, maxValue)
	// so you will be able to inspect and compare values when you go to the top of the tree.
	
	func countDominantNodes(_ root: TreeNode?) -> Int {
		
		var counter = 0
		var stack: [TreeNode] = []
		var current = root // should work like a pointer to a real node
		
		mainLoop: while !stack.isEmpty || current != nil {
			
			secondLoop: while let node = current {
				
				if let rightNode = node.right {
					
					stack.append(rightNode)
				}
				
				stack.append(node)
				current = node.left
			}
			
			current = stack.removeLast() // it's an optional value
			
			if !stack.isEmpty &&
				current?.right === stack.last &&
				current != nil {
				
				stack.removeLast()
				stack.append(current!)
				current = current?.right
				
			} else {
				
				// process the node
				
				if current?.left == nil && current?.right == nil {
					
					// it's a leaf
					counter += 1
				} else {
					
					let leftChildMaxVal = current?.left?.val ?? 0
					let rightChildMaxVal = current?.right?.val ?? 0
					let childrenMaxVal = max(
						leftChildMaxVal,
						rightChildMaxVal
					)
					
					if current!.val >= childrenMaxVal {
						
						// this node is dominant
						counter += 1
						
					} else {
						current!.val = childrenMaxVal
					}
				}
				
				
				current = nil // to reset the loop
			}
		}
		return counter
	}
}
