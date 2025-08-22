//
//  Untitled.swift
//  AlgoSample
//
//  Created by Jack on 8/20/25.
//

class BiTreeNode<T: Comparable> {
    var value: T
    var leftNode: BiTreeNode?
    var rightNode: BiTreeNode?
    init(value: T, leftNode: BiTreeNode? = nil, rightNode: BiTreeNode? = nil) {
        self.value = value
        self.leftNode = leftNode
        self.rightNode = rightNode
    }
    convenience init(value: T) {
        self.init(value: value, leftNode: nil, rightNode: nil)
    }
}

class BiTree<T: Comparable> {
    var root: BiTreeNode<T>?
    
    init(root: BiTreeNode<T>? = nil) {
        self.root = root
    }
    
    var isEmpty: Bool {
        root == nil
    }
}

extension BiTreeNode {
    // 前序遍历 (根-左-右)
    func preorderTraversal(visit: (T) -> Void) {
        visit(value)
        leftNode?.preorderTraversal(visit: visit)
        rightNode?.preorderTraversal(visit: visit)
    }
    
    // 中序遍历 (左-根-右)
    func inorderTraversal(visit: (T) -> Void) {
        leftNode?.inorderTraversal(visit: visit)
        visit(value)
        rightNode?.inorderTraversal(visit: visit)
    }
    
    // 后序遍历 (左-右-根)
    func postorderTraversal(visit: (T) -> Void) {
        leftNode?.postorderTraversal(visit: visit)
        rightNode?.postorderTraversal(visit: visit)
        visit(value)
    }
    
    // 层序遍历
    func levelOrderTraversal(visit: (T) -> Void) {
        var queue = [self]
        while !queue.isEmpty {
            let currentNode = queue.removeFirst()
            visit(currentNode.value)
            if let left = currentNode.leftNode {
                queue.append(left)
            }
            if let right = currentNode.rightNode {
                queue.append(right)
            }
        }
    }
}

extension BiTreeNode {
    // 计算树的高度
    var height: Int {
        return 1 + max(leftNode?.height ?? 0, rightNode?.height ?? 0)
    }
    
    // 判断是否为叶子节点
    var isLeaf: Bool {
        return leftNode == nil && rightNode == nil
    }
    
    // 查找节点
    func find(_ value: T) -> BiTreeNode? {
        if self.value == value {
            return self
        }
        return leftNode?.find(value) ?? rightNode?.find(value)
    }
    
    // 插入节点（简单的二叉搜索树插入）
    func insert(_ value: T) {
        if value < self.value {
            if let left = leftNode {
                left.insert(value)
            } else {
                leftNode = BiTreeNode(value: value)
            }
        } else {
            if let right = rightNode {
                right.insert(value)
            } else {
                rightNode = BiTreeNode(value: value)
            }
        }
    }
}
