module type PAIR = sig val pair : (int * int) end
module type VAL = sig val x : int end

module type MAKEPROJECTION = functor (Input : PAIR) -> VAL

module MakeFst : MAKEPROJECTION = functor (Input : PAIR) -> struct
	let x = Stdlib.fst Input.pair
end

module MakeSnd : MAKEPROJECTION = functor (Input : PAIR) -> struct
	let x = Stdlib.snd Input.pair
end

module Pair : PAIR = struct let pair = ( 21, 42 ) end

module Fst : VAL = MakeFst (Pair)
module Snd : VAL = MakeSnd (Pair)

let () = Printf.printf "Fst.x = %d, Snd.x = %d\n" Fst.x Snd.x
