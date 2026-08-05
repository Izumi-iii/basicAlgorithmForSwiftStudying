//
//  lc477.swift
//  BasicAlgorithmForSwiftStudying
//
//  Created by wangjie on 2026/8/5.
//

/*
 两个整数的 汉明距离 指的是这两个数字的二进制数对应位不同的数量。

 给你一个整数数组 nums，请你计算并返回 nums 中任意两个数之间 汉明距离的总和 。
 */

class Solution {
    func totalHammingDistance(_ nums: [Int]) -> Int {
        var result = 0
        let count = nums.count

        // nums[i] <= 10^9，最多使用 30 个二进制位
        for bit in 0..<30 {
            var ones = 0

            for number in nums {
                ones += (number >> bit) & 1
            }

            let zeros = count - ones
            result += ones * zeros
        }

        return result
    }
}
