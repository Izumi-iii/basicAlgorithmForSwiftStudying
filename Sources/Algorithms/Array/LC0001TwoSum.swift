public enum LC0001TwoSum {
    public static func solve(
        _ nums: [Int],
        _ target: Int
    ) -> [Int] {
        var indices: [Int: Int] = [:]

        for (index, number) in nums.enumerated() {
            if let previousIndex = indices[target - number] {
                return [previousIndex, index]
            }

            indices[number] = index
        }

        return []
    }
}
