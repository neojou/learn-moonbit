// Main package file for your library code.
// Put public APIs and shared helpers here.
// Keep blocks small and focused for easy refactors.

pub fn num_water_bottles(num_bottles: Int, num_exchange: Int) -> Int? {
    if num_bottles < 0 || num_exchange <= 1 {
      return None
    }
    // let num_drinks = num_water_bottles1(num_bottles, num_exchange)
    // let num_drinks = num_water_bottles2(num_bottles, num_exchange)
    // let num_drinks = num_water_bottles3(num_bottles, num_exchange)
    // let num_drinks = num_water_bottles4(num_bottles, num_exchange)
    let num_drinks = num_water_bottles5(num_bottles, num_exchange)
    Some(num_drinks)
}

pub fn num_water_bottles1(num_bottles: Int, num_exchange: Int) -> Int {
    fn drink(num_bottles: Int, num_drunk: Int) -> Int {
        if num_bottles >= num_exchange {
            let num_bottles = num_bottles - num_exchange + 1
            let num_drunk = num_drunk + num_exchange
            drink(num_bottles, num_drunk)
        } else {
            num_bottles + num_drunk
        }
    }
    drink(num_bottles, 0)
}

pub fn num_water_bottles2(num_bottles: Int, num_exchange: Int) -> Int {
    for num_full = num_bottles, num_empty = 0, num_drunk = 0 {
        if num_full > 0 {
            continue 0, num_empty + num_full, num_drunk + num_full
        } else if num_empty >= num_exchange {
            continue num_empty / num_exchange, num_empty % num_exchange, num_drunk
        } else {
            break num_drunk
        }
    }
}

pub fn num_water_bottles3(num_bottles: Int, num_exchange: Int) -> Int {
    fn drink(num_empty: Int, num_drunk: Int) -> Int {
        if num_empty < num_exchange {
            num_drunk
        } else {
            let new_bottles = num_empty / num_exchange
            let rem_empty = num_empty % num_exchange
            drink(new_bottles + rem_empty, num_drunk + new_bottles)
        }
    }
    drink(num_bottles, num_bottles)
}

pub fn num_water_bottles4(num_bottles : Int, num_exchange : Int) -> Int {
  for num_empty = num_bottles, num_drunk = num_bottles {
    if num_empty < num_exchange {
      break num_drunk
    } else {
      let new_bottles = num_empty / num_exchange
      let rem_empty = num_empty % num_exchange
      continue new_bottles + rem_empty, num_drunk + new_bottles
    }
  }
}

pub fn num_water_bottles5(num_bottles: Int, num_exchange: Int) -> Int {
    num_bottles + (num_bottles - 1) / (num_exchange - 1)
}
