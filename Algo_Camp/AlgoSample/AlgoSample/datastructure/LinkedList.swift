//
//  LinkedList.swift
//  SwiftListSample
//
//  Created by Jack on 8/17/25.
//

/// 链表节点
class ListNode<T> {
    var value: T
    var next: ListNode?
    
    init(value: T, next: ListNode? = nil) {
        self.value = value
        self.next = next
    }
}

/// 单链表
struct LinkedList<T> {
    private var head: ListNode<T>?
    private var tail: ListNode<T>?
    private(set) var count: Int = 0
    
    var isEmpty: Bool {
        return head == nil
    }
    
    var first: T? {
        return head?.value
    }
    
    var last: T? {
        return tail?.value
    }
}

extension LinkedList {
    /// 头部插入
    mutating func prepend(_ value: T) {
        let newNode = ListNode(value: value, next: head)
        head = newNode
        if tail == nil {
            tail = head
        }
        count += 1
    }
    
    /// 尾部插入
    mutating func append(_ value: T) {
        guard !isEmpty else {
            prepend(value)
            return
        }
        
        let newNode = ListNode(value: value)
        tail?.next = newNode
        tail = newNode
        count += 1
    }
    
    /// 在指定位置插入
    mutating func insert(_ value: T, at index: Int) {
        precondition(index >= 0 && index <= count, "Index out of bounds")
        
        if index == 0 {
            prepend(value)
            return
        } else if index == count {
            append(value)
            return
        }
        
        var currentNode = head
        for _ in 0..<index-1 {
            currentNode = currentNode?.next
        }
        
        let newNode = ListNode(value: value, next: currentNode?.next)
        currentNode?.next = newNode
        count += 1
    }
    
    /// 移除头部元素
    @discardableResult
    mutating func removeFirst() -> T? {
        defer {
            head = head?.next
            if isEmpty {
                tail = nil
            }
            count = Swift.max(0, count - 1)
        }
        return head?.value
    }
    
    /// 移除尾部元素
    @discardableResult
    mutating func removeLast() -> T? {
        guard let head = head else { return nil }
        
        if head.next == nil {
            return removeFirst()
        }
        
        var prev = head
        var current = head
        
        while let next = current.next {
            prev = current
            current = next
        }
        
        prev.next = nil
        tail = prev
        count -= 1
        return current.value
    }
    
    /// 移除指定位置元素
    @discardableResult
    mutating func remove(at index: Int) -> T? {
        precondition(index >= 0 && index < count, "Index out of bounds")
        
        if index == 0 {
            return removeFirst()
        } else if index == count - 1 {
            return removeLast()
        }
        
        var prev = head
        for _ in 0..<index-1 {
            prev = prev?.next
        }
        
        let nodeToRemove = prev?.next
        prev?.next = nodeToRemove?.next
        count -= 1
        return nodeToRemove?.value
    }
}

extension LinkedList: CustomStringConvertible {
    var description: String {
        var elements = [String]()
        var current = head
        while let node = current {
            elements.append("\(node.value)")
            current = node.next
        }
        return "[" + elements.joined(separator: " -> ") + "]"
    }
}

extension LinkedList: Sequence {
    func makeIterator() -> AnyIterator<T> {
        var current = head
        return AnyIterator {
            defer { current = current?.next }
            return current?.value
        }
    }
}

extension LinkedList where T: Equatable {
    func contains(_ value: T) -> Bool {
        var current = head
        while let node = current {
            if node.value == value {
                return true
            }
            current = node.next
        }
        return false
    }
    
    @discardableResult
    mutating func removeAll(_ value: T) -> Int {
        var removedCount = 0
        while let head = head, head.value == value {
            removeFirst()
            removedCount += 1
        }
        
        var prev = head
        var current = head?.next
        
        while let currentNode = current {
            if currentNode.value == value {
                prev?.next = currentNode.next
                if currentNode === tail {
                    tail = prev
                }
                current = currentNode.next
                count -= 1
                removedCount += 1
            } else {
                prev = current
                current = current?.next
            }
        }
        
        return removedCount
    }
}
