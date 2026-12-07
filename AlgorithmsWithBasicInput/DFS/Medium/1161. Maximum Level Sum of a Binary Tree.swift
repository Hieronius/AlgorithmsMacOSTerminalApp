//
//  1161. Maximum Level Sum of a Binary Tree.swift
//  AlgorithmsWithBasicInput
//
//  Created by Арсентий Халимовский on 06.12.2026.
//

import Foundation

// MARK: Problem Name: 1161. Maximum Level Sum of a Binary Tree
// MARK: Stats: 05.12.26 50 min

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
	
	func maxLevelSum(_ root: TreeNode?) -> Int {
		
		guard let root = root else { return 0 }
		
		var levels: [(Int, Int)] = []
		
		var currentLevel = 1
		var currentSum = 0
		
		var queue: [TreeNode?] = [root, nil]
		
		while !queue.isEmpty {
			
			guard let node = queue.removeFirst() else {
				
				let pair = (currentLevel, currentSum)
				levels.append(pair)
				
				if !queue.isEmpty {
					
					currentSum = 0
					currentLevel += 1
					queue.append(nil)
					continue
					
				} else {
					
					break
				}
			}
			
			currentSum += node.val
			
			if let leftNode = node.left {
				
				queue.append(leftNode)
			}
			
			if let rightNode = node.right {
				
				queue.append(rightNode)
			}
		}
		
		let maxSum = (levels.map {$0.1}).max()
		let minLevel = ((levels.filter {$0.1 == maxSum}.map) {$0.0}).min()
		return minLevel ?? 0
	}
