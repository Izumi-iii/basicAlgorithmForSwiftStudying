//
//  lc478.swift
//  BasicAlgorithmForSwiftStudying
//
//  Created by wangjie on 2026/8/6.
//

import math_h

/*
 给定圆的半径和圆心的位置，实现函数 randPoint ，在圆中产生均匀随机点。

 实现 Solution 类:

 Solution(double radius, double x_center, double y_center) 用圆的半径 radius 和圆心的位置 (x_center, y_center) 初始化对象
 randPoint() 返回圆内的一个随机点。圆周上的一点被认为在圆内。答案作为数组返回 [x, y] 。
 */


class Solutionlc478 {

    let radius: Double
    let x_center: Double
    let y_center: Double

    init(_ radius: Double, _ x_center: Double, _ y_center: Double) {
        self.radius = radius
        self.x_center = x_center
        self.y_center = y_center
    }
    
    func randPoint() -> [Double] {
        
        let angle = Double.random(in: 0.0..<(2.0 * Double.pi))
        let distance = radius * sqrt(Double.random(in: 0.0..<1.0))

        let x = x_center + distance * cos(angle)
        let y = y_center + distance * sin(angle)

        return [x,y]

    }
}

/**
 * Your Solution object will be instantiated and called as such:
 * let obj = Solution(radius, x_center, y_center)
 * let ret_1: [Double] = obj.randPoint()
 */
