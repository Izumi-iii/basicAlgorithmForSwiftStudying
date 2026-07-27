//
//  lc1464.swift
//  BasicAlgorithmForSwiftStudying
//
//  Created by wangjie on 2026/7/27.
//

//给你一个整数数组 nums，请你选择数组的两个不同下标 i 和 j，使 (nums[i]-1)*(nums[j]-1) 取得最大值。请你计算并返回该式的最大值。

func maxProduct(_ nums: [Int]) -> Int {
    var largest = 0
    var secondLargest = 0
    
    for num in nums {
        if num > largest {
            secondLargest = largest
            largest = num
        } else if num > secondLargest {
            secondLargest = num
        }
    }
    
    return (largest-1) * (secondLargest - 1)
}
