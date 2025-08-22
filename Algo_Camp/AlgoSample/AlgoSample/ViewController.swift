//
//  ViewController.swift
//  AlgoSample
//
//  Created by Jack on 8/19/25.
//

import UIKit

extension String {
    subscript(_ range: CountableRange<Int>) -> Substring {
        let start = index(startIndex, offsetBy: max(0, range.lowerBound))
        let end = index(start, offsetBy: min(count - range.lowerBound, range.upperBound - range.lowerBound))
        return self[start..<end]
    }
    
    subscript(_ range: CountableClosedRange<Int>) -> Substring {
        return self[range.lowerBound..<range.upperBound + 1]
    }
    
    subscript(_ range: PartialRangeUpTo<Int>) -> Substring {
        return self[0..<range.upperBound]
    }
    
    subscript(_ range: PartialRangeThrough<Int>) -> Substring {
        return self[0...range.upperBound]
    }
    
    subscript(_ range: PartialRangeFrom<Int>) -> Substring {
        return self[range.lowerBound..<count]
    }
}

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        let text = "Hello, Swift Programming"

        // 使用下标范围
        let sub1 = text[..<5]        // "Hello"
        let sub2 = text[7...11]      // "Swift"
        let sub3 = text[13...]       // "Programming"

        // 使用具体下标
        let start = text.index(text.startIndex, offsetBy: 7)
        let end = text.index(text.startIndex, offsetBy: 11)
        let sub4 = text[start...end] // "Swift"
        
        // Do any additional setup after loading the view.
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        testBiTree()
    }

    func testBiTree() {
        let nodeD = BiTreeNode(value: "D")
        let nodeE = BiTreeNode(value: "E")
        let nodeF = BiTreeNode(value: "F")
        let nodeG = BiTreeNode(value: "G")
        
        let nodeB = BiTreeNode(value: "B", leftNode: nodeD, rightNode: nodeE)
        let nodeC = BiTreeNode(value: "C", leftNode: nodeF, rightNode: nodeG)
        let rootNode = BiTreeNode(value: "A", leftNode: nodeB, rightNode: nodeC)

        let tree = BiTree(root: rootNode)

        // 遍历示例
        print("前序遍历:")
        tree.root?.preorderTraversal { print($0) }  // A, B, D, E, C, F, G

        print("\n中序遍历:")
        tree.root?.inorderTraversal { print($0) }   // D, B, E, A, F, C, G

        print("\n后序遍历:")
        tree.root?.postorderTraversal { print($0) } // D, E, B, F, G, C, A

        print("\n层序遍历:")
        tree.root?.levelOrderTraversal { print($0) } // A, B, C, D, E, F, G
    }

}

