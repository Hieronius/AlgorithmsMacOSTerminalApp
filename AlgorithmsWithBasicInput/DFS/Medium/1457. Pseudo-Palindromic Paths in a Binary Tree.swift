//
//  1457. Pseudo-Palindromic Paths in a Binary Tree.swift
//  AlgorithmsWithBasicInput
//
//  Created by Арсентий Халимовский on 28.12.2026.
//

import Foundation

// MARK: Problem Name: 1457. Pseudo-Palindromic Paths in a Binary Tree
// MARK: Stats: 08.12.26 - 28.12.26 10h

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

class ListNode {
	
	var data: (TreeNode, [Int: Int])
	var next: ListNode?
	
	init(_ data: (TreeNode, [Int: Int]), next: ListNode? = nil) {
		self.data = data
		self.next = next
	}
}

class LinkedList {
	
	var head: ListNode?
	var tail: ListNode?
	
	var isEmpty: Bool {
		head == nil
	}
	
	func addFront(_ data: (TreeNode, [Int: Int])) {
		
		let newNode = ListNode(data)
		
		guard !isEmpty else {
			head = newNode
			tail = newNode
			return
		}
		
		newNode.next = head
		head = newNode
	}
	
	func addBack(_ data: (TreeNode, [Int: Int])) {
		
		let newNode = ListNode(data)
		
		guard !isEmpty else {
			head = newNode
			tail = newNode
			return
		}
		
		tail?.next = newNode
		tail = newNode
		return
	}
	
	@discardableResult
	func removeFront() -> ListNode? {
		
		guard !isEmpty else { return nil }
		
		let node = head
		head = head?.next
		
		return node
	}
}

// MARK: - Solution

class Solution {
	
	// MARK: isPalindrome method should be refactored accordingly to the edge case like [1: 1, 2: 1] - not palindrome by the problem, but will return true because of my code
	
	
	
	func pseudoPalindromicPaths (_ root: TreeNode?) -> Int {
		
		let paths = findPaths(root)
		var counter = 0
		
		for path in paths {
			counter += isPalindrome(path)
		}
		return counter
	}
	
	func isPalindrome(_ path: [Int: Int]) -> Int {
		
		guard path.count > 1 else { return 1 } // [1: 1] -> true
		
		// why case [2:1, 1:2] isn't working?
		
		var didFoundOdd = false
		
		for value in path.values {
			
			if didFoundOdd == false {
				
				if value % 2 != 0 {
					
					didFoundOdd = true
				}
				
			} else if didFoundOdd == true {
				
				// found more than a single odd value
				// which mean we cannot construct palindrome
				
				if value % 2 != 0 {
					
					return 0
				}
			}
		}
		return 1
	}
	
	func findPaths(_ root: TreeNode?) -> [[Int:Int]] {
		
		guard let root = root else { return [] }
		
		var paths: [[Int: Int]] = []
		var queue = LinkedList()
		
		queue.addBack((root, [root.val: 1]))
		
		while !queue.isEmpty {
			
			var (node, path) = queue.removeFront()!.data
			
			if let leftNode = node.left {
				
				var newPath = path
				newPath[leftNode.val, default: 0] += 1
				
				queue.addBack((leftNode, newPath))
			}
			
			if let rightNode = node.right {
				
				var newPath = path
				newPath[rightNode.val, default: 0] += 1
				
				queue.addBack((rightNode, newPath))
			}
			
			if node.left == nil && node.right == nil {
				
				// found leaf
				paths.append(path)
			}
		}
		return paths
	}
