// Whitebox tests run within the package scope.
// Use them to validate internal helpers or invariants.
// Keep them focused; public behavior belongs in `_test.mbt`.

test {
    assert_eq(num_water_bottles(9, 3), 13) // 9 + 3 + 1 = 13
    assert_eq(num_water_bottles(15, 4), 19)
}

