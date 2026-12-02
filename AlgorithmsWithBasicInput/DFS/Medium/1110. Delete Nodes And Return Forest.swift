//
//  1110. Delete Nodes And Return Forest.swift
//  AlgorithmsWithBasicInput
//
//  Created by Арсентий Халимовский on 16.11.2026.
//

import Foundation

// MARK: Problem Name: 1110. Delete Nodes And Return Forest

// MARK: Stats: 12.11.26 - 15.11.26 30min + 45min + 45min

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
	
	// think recursive postorder
	// code below does not delete the toDetele nodes from the tree and answer it does provide
	
	func delNodes(_ root: TreeNode?, _ to_delete: [Int]) -> [TreeNode?] {
		
		guard let root = root else { return [] }
		
		if to_delete.contains(root.val) && (root.left != nil || root.right != nil) {
			
			return delNodes(root.left, to_delete) + delNodes(root.right, to_delete) + []
		} else {
			
			return delNodes(root.left, to_delete) + delNodes(root.right, to_delete) + [root]
		}
	}
