let () =
	let ace = Card.newCard Card.Value.As Card.Color.Spade in
	let king = Card.newCard Card.Value.King Card.Color.Diamond in
	let heart = Card.newCard Card.Value.T2 Card.Color.Heart in
	let club = Card.newCard Card.Value.T3 Card.Color.Club in

	print_endline ("newCard As Spade -> " ^ Card.toString ace);
	print_endline ("getValue AS = As -> " ^ string_of_bool (Card.getValue ace = Card.Value.As));
	print_endline ("getColor AS = Spade -> " ^ string_of_bool (Card.getColor ace = Card.Color.Spade));
	print_endline ("toString AS -> " ^ Card.toString ace);
	print_endline ("toStringVerbose AS -> " ^ Card.toStringVerbose ace);

	print_endline ("allSpades -> " ^ String.concat " " (List.map Card.toString Card.allSpades));
	print_endline ("allHearts -> " ^ String.concat " " (List.map Card.toString Card.allHearts));
	print_endline ("allDiamonds -> " ^ String.concat " " (List.map Card.toString Card.allDiamonds));
	print_endline ("allClubs -> " ^ String.concat " " (List.map Card.toString Card.allClubs));
	print_endline ("all: number of cards -> " ^ string_of_int (List.length Card.all));

	print_endline ("compare AS KD -> " ^ string_of_int (Card.compare ace king));
	print_endline ("compare KD AS -> " ^ string_of_int (Card.compare king ace));
	print_endline ("compare AS AS -> " ^ string_of_int (Card.compare ace ace));
	print_endline ("max AS KD -> " ^ Card.toString (Card.max ace king));
	print_endline ("min AS KD -> " ^ Card.toString (Card.min ace king));
	print_endline ("best [KD; AS; 2H] -> " ^ Card.toString (Card.best [king; ace; heart]));
	print_string "best [] -> ";
	(try
		ignore (Card.best []);
		print_endline "ERROR: no exception"
	with Invalid_argument message ->
		print_endline ("Invalid_argument: " ^ message));

	print_endline ("isOf AS Heart -> " ^ string_of_bool (Card.isOf ace Card.Color.Heart));
	print_endline ("isSpade AS -> " ^ string_of_bool (Card.isSpade ace));
	print_endline ("isHeart 2H -> " ^ string_of_bool (Card.isHeart heart));
	print_endline ("isDiamond KD -> " ^ string_of_bool (Card.isDiamond king));
	print_endline ("isClub 3C -> " ^ string_of_bool (Card.isClub club))
