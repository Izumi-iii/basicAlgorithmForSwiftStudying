//
//  lc1009.swift
//  BasicAlgorithmForSwiftStudying
//
//  Created by wangjie on 2026/8/5.
//

/*
 每个非负整数 N 都有其二进制表示。例如， 5 可以被表示为二进制 "101"，11 可以用二进制 "1011" 表示，依此类推。注意，除 N = 0 外，任何二进制表示中都不含前导零。

 二进制的反码表示是将每个 1 改为 0 且每个 0 变为 1。例如，二进制数 "101" 的二进制反码为 "010"。

 给你一个十进制数 N，请你返回其二进制表示的反码所对应的十进制整数。
 */

class Solution {
    func bitwiseComplement(_ n: Int) -> Int {
        if n == 0 { return 1 }
        var mask = 1
        while mask <= n {
            mask = mask << 1
        }
        mask -= 1
        return n ^ mask
    }
}
