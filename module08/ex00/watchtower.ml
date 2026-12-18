type hour = int

let zero = 0

let add first second = (first + second) mod 12

let sub first second = ((first - second) mod 12 + 12) mod 12
