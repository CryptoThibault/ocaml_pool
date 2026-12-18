let () =
	Printf.printf "zero -> %d (expected 0)\n" Watchtower.zero;
	print_newline ();
	List.iter (fun (first, second, expected) ->
		Printf.printf "add %d %d -> %d (expected %d)\n"
			first second (Watchtower.add first second) expected
	) [
		3, 4, 7;
		10, 5, 3;
		11, 1, 0;
		11, 11, 10;
		0, 7, 7;
		7, 0, 7
	];
	print_newline ();
	List.iter (fun (first, second, expected) ->
		Printf.printf "sub %d %d -> %d (expected %d)\n"
			first second (Watchtower.sub first second) expected
	) [
		9, 4, 5;
		3, 5, 10;
		0, 1, 11;
		7, 7, 0;
		7, 0, 7
	];
	Printf.printf "\nAssociativity -> %b (expected true)\n"
		(Watchtower.add (Watchtower.add 10 5) 8
		= Watchtower.add 10 (Watchtower.add 5 8))
