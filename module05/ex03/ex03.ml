module type FRACTIONNAL_BITS = sig
	val bits : int
end

module type FIXED = sig
	type t
	val of_float : float -> t
	val of_int : int -> t
	val to_float : t -> float
	val to_int : t -> int
	val to_string : t -> string
	val zero : t
	val one : t
	val succ : t -> t
	val pred : t -> t
	val min : t -> t -> t
	val max : t -> t -> t
	val gth : t -> t -> bool
	val lth : t -> t -> bool
	val gte : t -> t -> bool
	val lte : t -> t -> bool
	val eqp : t -> t -> bool
	val eqs : t -> t -> bool
	val add : t -> t -> t
	val sub : t -> t -> t
	val mul : t -> t -> t
	val div : t -> t -> t
	val foreach : t -> t -> (t -> unit) -> unit
end

module type MAKE = functor (Input : FRACTIONNAL_BITS) -> FIXED

module Make : MAKE = functor (Input : FRACTIONNAL_BITS) -> struct
	type t = int

	let scale = 1 lsl Input.bits

	let of_float value =
		let scaled = value *. float_of_int scale in
		let offset = if scaled >= 0. then 0.5 else -0.5 in
		int_of_float (scaled +. offset)

	let of_int value = value * scale

	let to_float value = float_of_int value /. float_of_int scale

	let to_int value = value / scale

	let to_string value = string_of_float (to_float value)

	let zero = 0

	let one = of_int 1

	let succ value = value + 1

	let pred value = value - 1

	let min first second = Stdlib.min first second

	let max first second = Stdlib.max first second

	let gth first second = first > second

	let lth first second = first < second

	let gte first second = first >= second

	let lte first second = first <= second

	let eqp first second = first == second

	let eqs first second = first = second

	let add first second = first + second

	let sub first second = first - second

	let mul first second = first * second / scale

	let div first second = first * scale / second

	let foreach first last f =
		let rec loop index =
			if index <= last then begin
				f index;
				loop (index + 1)
			end
		in
		loop first
end

module Fixed4 : FIXED = Make(struct let bits = 4 end)
module Fixed8 : FIXED = Make(struct let bits = 8 end)

let () =
	let x8 = Fixed8.of_float 21.10 in
	let y8 = Fixed8.of_float 21.32 in
	let r8 = Fixed8.add x8 y8 in
	print_endline (Fixed8.to_string r8);
	Fixed4.foreach Fixed4.zero Fixed4.one (fun f ->
		print_endline (Fixed4.to_string f)
	)

let () =
	let x = Fixed4.of_float 1.5 in
	let y = Fixed4.of_float (-0.5) in
	Printf.printf "Conversions -> %g, %d, %s\n"
		(Fixed4.to_float x) (Fixed4.to_int (Fixed4.of_int (-2))) (Fixed4.to_string x);
	Printf.printf "zero / one -> %s / %s\n"
		(Fixed4.to_string Fixed4.zero) (Fixed4.to_string Fixed4.one);
	Printf.printf "succ / pred -> %s / %s\n"
		(Fixed4.to_string (Fixed4.succ x)) (Fixed4.to_string (Fixed4.pred x));
	Printf.printf "min / max -> %s / %s\n"
		(Fixed4.to_string (Fixed4.min x y)) (Fixed4.to_string (Fixed4.max x y));
	Printf.printf "gth / lth / gte / lte -> %b / %b / %b / %b\n"
		(Fixed4.gth x y) (Fixed4.lth x y) (Fixed4.gte x x) (Fixed4.lte x x);
	Printf.printf "eqp / eqs -> %b / %b\n"
		(Fixed4.eqp x x) (Fixed4.eqs x (Fixed4.of_float 1.5));
	Printf.printf "add / sub -> %s / %s\n"
		(Fixed4.to_string (Fixed4.add x y)) (Fixed4.to_string (Fixed4.sub x y));
	Printf.printf "mul / div -> %s / %s\n"
		(Fixed4.to_string (Fixed4.mul x y)) (Fixed4.to_string (Fixed4.div x y))
