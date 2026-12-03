module Card = struct
	module Color = struct
		type t = Spade | Heart | Diamond | Club

		let all = [Spade; Heart; Diamond; Club]

		let toString color =
			match color with
			| Spade -> "S"
			| Heart -> "H"
			| Diamond -> "D"
			| Club -> "C"

		let toStringVerbose color =
			match color with
			| Spade -> "Spade"
			| Heart -> "Heart"
			| Diamond -> "Diamond"
			| Club -> "Club"
	end

	module Value = struct
		type t = T2 | T3 | T4 | T5 | T6 | T7 | T8 | T9 | T10 | Jack | Queen | King | As

		let all = [T2; T3; T4; T5; T6; T7; T8; T9; T10; Jack; Queen; King; As]

		let toInt value =
			match value with
			| T2 -> 1
			| T3 -> 2
			| T4 -> 3
			| T5 -> 4
			| T6 -> 5
			| T7 -> 6
			| T8 -> 7
			| T9 -> 8
			| T10 -> 9
			| Jack -> 10
			| Queen -> 11
			| King -> 12
			| As -> 13

		let toString value =
			match value with
			| T2 -> "2"
			| T3 -> "3"
			| T4 -> "4"
			| T5 -> "5"
			| T6 -> "6"
			| T7 -> "7"
			| T8 -> "8"
			| T9 -> "9"
			| T10 -> "10"
			| Jack -> "J"
			| Queen -> "Q"
			| King -> "K"
			| As -> "A"

		let toStringVerbose value =
			match value with
			| Jack -> "Jack"
			| Queen -> "Queen"
			| King -> "King"
			| As -> "As"
			| _ -> toString value

		let next value =
			match value with
			| T2 -> T3
			| T3 -> T4
			| T4 -> T5
			| T5 -> T6
			| T6 -> T7
			| T7 -> T8
			| T8 -> T9
			| T9 -> T10
			| T10 -> Jack
			| Jack -> Queen
			| Queen -> King
			| King -> As
			| As -> invalid_arg "Value.next"

		let previous value =
			match value with
			| T2 -> invalid_arg "Value.previous"
			| T3 -> T2
			| T4 -> T3
			| T5 -> T4
			| T6 -> T5
			| T7 -> T6
			| T8 -> T7
			| T9 -> T8
			| T10 -> T9
			| Jack -> T10
			| Queen -> Jack
			| King -> Queen
			| As -> King
	end

	type t = { value : Value.t; color : Color.t }

	let newCard value color = { value; color}

	let allSpades = List.map (fun value -> newCard value Color.Spade) Value.all

	let allHearts = List.map (fun value -> newCard value Color.Heart) Value.all

	let allDiamonds = List.map (fun value -> newCard value Color.Diamond) Value.all

	let allClubs = List.map (fun value -> newCard value Color.Club) Value.all

	let all = List.concat [allSpades; allHearts; allDiamonds; allClubs]

	let getValue card = card.value

	let getColor card = card.color

	let toString card = Value.toString card.value ^ Color.toString card.color

	let toStringVerbose card = "Card(" ^ Value.toStringVerbose card.value
		^ ", " ^ Color.toStringVerbose card.color ^ ")"

	let compare first second = Value.toInt first.value - Value.toInt second.value

	let max first second =
		if compare first second >= 0 then
			first
		else
			second


	let min first second =
		if compare first second <= 0 then
			first
		else
			second

	let best cards =
		match cards with
		| [] -> invalid_arg "Card.best"
		| first :: rest -> List.fold_left max first rest

	let isOf card color = card.color = color

	let isSpade card = card.color = Color.Spade

	let isHeart card = card.color = Color.Heart

	let isDiamond card = card.color = Color.Diamond

	let isClub card = card.color = Color.Club

end

type t = Card.t list

let newDeck () =
	let rec addCard remaining deck =
		match remaining with
		| [] -> deck
		| _ ->
			let index = Random.int (List.length remaining) in
			let updated = List.filteri (fun i _ -> i <> index) remaining in
			let card = List.nth remaining index in
			addCard updated (card :: deck)
	in
	addCard Card.all []

let toStringList deck = List.map Card.toString deck

let toStringListVerbose deck = List.map Card.toStringVerbose deck

let drawCard deck =
	match deck with
	| [] -> failwith "Deck.drawCard: empty deck"
	| first :: rest -> (first, rest)
