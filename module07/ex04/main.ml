let string_of_side molecules =
	String.concat " + " (List.map (fun (molecule, coefficient) ->
		(if coefficient = 1 then "" else string_of_int coefficient ^ " ")
		^ molecule#formula
	) molecules)

let () =
	let combustion =
		new Alkane_combustion.alkane_combustion [new Alkane.methane]
	in
	Printf.printf "Before balance -> %b\n" combustion#is_balanced;
	(try
		ignore combustion#get_start
	with Failure message -> Printf.printf "get_start -> %s\n" message);
	(try
		ignore combustion#get_result
	with Failure message -> Printf.printf "get_result -> %s\n" message);
	List.iter (fun (name, alkanes) ->
		let balanced = (new Alkane_combustion.alkane_combustion alkanes)#balance in
		Printf.printf "\n%s -> %s -> %s\nBalanced -> %b\n"
			name
			(string_of_side balanced#get_start)
			(string_of_side balanced#get_result)
			balanced#is_balanced
	) [
		"Methane", [new Alkane.methane];
		"Ethane", [new Alkane.ethane];
		"Propane", [new Alkane.propane];
		"Butane", [new Alkane.butane];
		"Octane", [new Alkane.octane];
		"Methane + ethane", [new Alkane.methane; new Alkane.ethane];
		"Methane twice", [new Alkane.methane; new Alkane.methane]
	];
	let balanced = combustion#balance in
	let balanced_again = balanced#balance in
	Printf.printf "\nOriginal after balance -> %b\n" combustion#is_balanced;
	Printf.printf "Balance twice -> %b\n"
		(balanced_again#is_balanced
		&& string_of_side balanced#get_start = string_of_side balanced_again#get_start
		&& string_of_side balanced#get_result = string_of_side balanced_again#get_result)
