module type MONOID = sig
	type element

	val zero1 : element
	val zero2 : element
	val add : element -> element -> element
	val sub : element -> element -> element
	val mul : element -> element -> element
	val div : element -> element -> element
end

module INT = struct
	type element = int

	let zero1 = 0

	let zero2 = 1

	let add first second = first + second

	let sub first second = first - second

	let mul first second = first * second

	let div first second = first / second
end

module FLOAT = struct
	type element = float

	let zero1 = 0.

	let zero2 = 1.

	let add first second = first +. second

	let sub first second = first -. second

	let mul first second = first *. second

	let div first second = first /. second
end

module Calc (M : MONOID) = struct
	let add first second = M.add first second

	let sub first second = M.sub first second

	let mul first second = M.mul first second

	let div first second = M.div first second

	let power x exponent =
		let rec helper r n =
			if n = 0 then r
			else helper (M.mul r x) (n - 1)
		in
		helper M.zero2 exponent

	let fact x =
		let rec helper r n =
			if n = M.zero1 then r
			else helper (M.mul r n) (M.sub n M.zero2)
		in
		helper M.zero2 x
end
