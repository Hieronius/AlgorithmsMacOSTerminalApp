//
//  129. Sum Root to Leaf Numbers.swift
//  AlgorithmsWithBasicInput
//
//  Created by Арсентий Халимовский on 05.12.2026.
//

import Foundation

// MARK: Problem Name: 129. Sum Root to Leaf Numbers
// MARK: Stats: 05.12.26 30min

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
	
	// Use level traversal and create a string representation of the leafs
	// After convert these strings into Int and calculate it's sum
	
	func sumNumbers(_ root: TreeNode?) -> Int {
		
		guard let root = root else { return -999 }
		
		var leafs: [String] = []
		var queue: [(TreeNode, String)] = [(root, "\(root.val)")]
		
		while !queue.isEmpty {
			
			let (node, path) = queue.removeFirst()
			
			if let leftNode = node.left {
				
				let newPath = path + "\(leftNode.val)"
				queue.append((leftNode, newPath))
			}
			
			if let rightNode = node.right {
				
				let newPath = path + "\(rightNode.val)"
				queue.append((rightNode, newPath))
			}
			
			if node.left == nil && node.right == nil {
				
				// it's a leaf
				leafs.append(path)
			}
		}
		
		var counter = 0
		
		for leaf in leafs {
			
			guard let num = Int(leaf) else { continue }
			counter += num
		}
		return counter
	}
