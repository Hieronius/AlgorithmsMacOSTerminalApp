//
//  199. Binary Tree Right Side View.swift
//  AlgorithmsWithBasicInput
//
//  Created by Арсентий Халимовский on 29.11.2026.
//

import Foundation

// MARK: Problem Name: 199. Binary Tree Right Side View
// MARK: Stats: 29.11.26 1h30m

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
	
	// MARK: Current approach - LevelOrder traversal
	
	func rightSideView(_ root: TreeNode?) -> [Int] {
		
		guard let root = root else { return [] }
		
		var frontNode = -111 // filler value for debugging
		var isNewLevel = true // we want only a single value from each level
		var nodes: [Int] = [root.val] // if we have root it will be always on the top layer of the tree
		
		var queue: [TreeNode?] = [root, nil]
		
		while !queue.isEmpty {
			
			guard let node = queue.removeFirst() else {
				
				// means it's not a last level of the tree
				
				if !queue.isEmpty {
					queue.append(nil) // to define a new level
					isNewLevel = true
					nodes.append(frontNode)
					frontNode = -111
					
					continue
					
				// this is a last level of the tree
					
				} else {
					
					break
				}
			}
			
			// process right nodes first so we will be able to simulate standing in front of it from the right
			
			if let rightNode = node.right {
				
				if isNewLevel {
					
					frontNode = rightNode.val
					isNewLevel = false
					
				}
				queue.append(rightNode)
			}
			
			if let leftNode = node.left {
				
				if isNewLevel {
					
					frontNode = leftNode.val
					isNewLevel = false
				}
				queue.append(leftNode)
			}
		}
		return nodes
	}
