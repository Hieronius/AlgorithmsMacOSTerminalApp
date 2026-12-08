//
//  508. Most Frequent Subtree Sum.swift
//  AlgorithmsWithBasicInput
//
//  Created by Арсентий Халимовский on 07.12.2026.
//

import Foundation

// MARK: Problem Name: 508. Most Frequent Subtree Sum
// MARK: Stats: 06.12.26 - 07.12.26 1h30 min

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
	
	func findFrequentTreeSum(_ root: TreeNode?) -> [Int] {
		
		var sums: [Int: Int] = [:]
		var stack: [TreeNode] = []
		var current = root
		
		while !stack.isEmpty || current != nil {
			
			while let node = current {
				
				if let rightNode = node.right {
					
					stack.append(rightNode)
				}
				
				stack.append(node)
				current = node.left
			}
			
			current = stack.removeLast()
			
			if !stack.isEmpty &&
				current != nil &&
				current?.right === stack.last {
				
				stack.removeLast()
				stack.append(current!)
				current = current!.right
				
			} else {
				
				// process the node
				
				if current!.left == nil && current!.right == nil {
					
					sums[current!.val, default: 0] += 1
					
				} else if current!.left != nil && current!.right == nil {
					
					current!.val = current!.val + current!.left!.val
					sums[current!.val, default: 0] += 1
					
				} else if current!.left == nil && current!.right != nil {
					
					current!.val = current!.val + current!.right!.val
					sums[current!.val, default: 0] += 1
					
				} else if current!.left != nil && current!.right != nil {
					
					current!.val = current!.val + current!.left!.val + current!.right!.val
					sums[current!.val, default: 0] += 1
				}
				
				current = nil
			}
		}
		// place to process sums dict
		let maxFrequency = sums.values.max() ?? 0
		let answer = Array((sums.filter { $0.value == maxFrequency}).keys )
		return answer
	}
