import Testing
@testable import Algorithms

@Test
func twoSumFindsMatchingIndices() {
    let result = LC0001TwoSum.solve(
        [2, 7, 11, 15],
        9
    )

    #expect(result == [0, 1])
}
