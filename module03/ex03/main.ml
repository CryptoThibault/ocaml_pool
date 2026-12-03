let () =
	Random.self_init ();

	let deck = Deck.newDeck () in
	print_endline ("Deck -> " ^ String.concat " " (Deck.toStringList deck));
	print_endline ("Another deck -> " ^ String.concat " " (Deck.toStringList (Deck.newDeck ())));
	print_endline ("Verbose (first 3) -> " ^ String.concat " "
		(List.filteri (fun i _ -> i < 3) (Deck.toStringListVerbose deck)));

	let first, rest = Deck.drawCard deck in
	let second, rest = Deck.drawCard rest in
	let third, rest = Deck.drawCard rest in
	print_endline ("Drawn -> " ^ Deck.Card.toString first ^ " "
		^ Deck.Card.toString second ^ " " ^ Deck.Card.toString third);
	print_endline ("Remaining -> " ^ String.concat " " (Deck.toStringList rest));
	print_endline ("Remaining count -> " ^ string_of_int (List.length (Deck.toStringList rest)));

	let rec discard count current =
		if count = 0 then current
		else
			let _, next = Deck.drawCard current in
			discard (count - 1) next
	in
	let empty = discard 49 rest in
	print_endline ("Empty deck -> [" ^ String.concat " " (Deck.toStringList empty) ^ "]");
	print_string "Draw from empty deck -> ";
	(try
		ignore (Deck.drawCard empty);
		print_endline "ERROR: no exception"
	with Failure message ->
		print_endline ("Failure: " ^ message))
