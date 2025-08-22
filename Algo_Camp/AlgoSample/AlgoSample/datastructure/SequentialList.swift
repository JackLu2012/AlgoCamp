//
//  SequentialList.swift
//  SwiftListSample
//
//  Created by Jack on 8/17/25.
//

struct SequentialList<T> {
    private var elements: [T]
    private var capacity: Int
    private let expansionFactor: Double
    
    /// 初始化顺序表
    /// - Parameters:
    ///   - capacity: 初始容量
    ///   - expansionFactor: 扩容因子（默认1.5）
    init(capacity: Int = 10, expansionFactor: Double = 1.5) {
        precondition(capacity > 0, "Capacity must be positive")
        precondition(expansionFactor > 1.0, "Expansion factor must > 1.0")
        
        self.elements = []
        self.elements.reserveCapacity(capacity)
        self.capacity = capacity
        self.expansionFactor = expansionFactor
    }
    
    /// 元素数量
    var count: Int {
        return elements.count
    }
    
    /// 是否为空
    var isEmpty: Bool {
        return elements.isEmpty
    }
    
    /// 当前容量
    var currentCapacity: Int {
        return capacity
    }
    
    /// 追加元素
    mutating func append(_ element: T) {
        checkCapacity()
        elements.append(element)
    }
    
    /// 插入元素
    mutating func insert(_ element: T, at index: Int) {
        checkCapacity()
        elements.insert(element, at: index)
    }
    
    /// 移除元素
    @discardableResult
    mutating func remove(at index: Int) -> T {
        return elements.remove(at: index)
    }
    
    /// 获取元素
    subscript(index: Int) -> T {
        get {
            return elements[index]
        }
        set {
            elements[index] = newValue
        }
    }
    
    /// 检查并扩容
    private mutating func checkCapacity() {
        if elements.count == capacity {
            let newCapacity = Int(Double(capacity) * expansionFactor)
            elements.reserveCapacity(newCapacity)
            capacity = newCapacity
            print("Expanded capacity to \(newCapacity)")
        }
    }
}

extension SequentialList: CustomStringConvertible {
    var description: String {
        return "SequentialList(count: \(count), capacity: \(capacity)): " + elements.description
    }
}

extension SequentialList: Sequence {
    func makeIterator() -> AnyIterator<T> {
        var index = 0
        return AnyIterator {
            guard index < self.elements.count else { return nil }
            defer { index += 1 }
            return self.elements[index]
        }
    }
}

extension SequentialList where T: Equatable {
    /// 查找元素索引
    func firstIndex(of element: T) -> Int? {
        return elements.firstIndex(of: element)
    }
    
    /// 是否包含元素
    func contains(_ element: T) -> Bool {
        return elements.contains(element)
    }
}
