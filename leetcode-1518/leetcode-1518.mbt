// Main package file for your library code.
// Put public APIs and shared helpers here.
// Keep blocks small and focused for easy refactors.

fn num_water_bottles(num_bottles: Int, num_exchange: Int) -> Int {
    fn drink(empty: Int, drunk: Int) -> Int {
        if empty < num_exchange {
            drunk
        } else {
            let new_bottles = empty / num_exchange
            let rem_empty = empty % num_exchange
            drink(new_bottles + rem_empty, drunk + new_bottles)
        }
    }

    drink(num_bottles, num_bottles)
}
