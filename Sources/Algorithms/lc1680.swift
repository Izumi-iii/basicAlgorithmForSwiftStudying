//
//  lc1680.swift
//  BasicAlgorithmForSwiftStudying
//
//  Created by wangjie on 2026/7/27.
//

//给你一个整数 n ，请你将 1 到 n 的二进制表示连接起来，并返回连接结果对应的 十进制 数字对 10^9 + 7 取余的结果。

func concatenatedBinary(_ n: Int) -> Int {
    let modelu = 1000000007
    var result = 0
    var bitLenght = 0
    
    for number in 1...n {
        if number == ( 1 << bitLenght) {
            bitLenght += 1
        }
        
        result = ((result << bitLenght) + number) % modelu
    }
    
    return result
}
