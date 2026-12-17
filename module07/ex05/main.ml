let string_of_side molecules =
	String.concat " + " (List.map (fun (molecule, coefficient) ->
		(if coefficient = 1 then "" else string_of_int coefficient ^ " ")
		^ molecule#formula
	) molecules)

let () =
	List.iter (fun (start, alkanes) ->
		let combustion = new Alkane_combustion.alkane_combustion alkanes in
		List.iter (fun (oxygen, products) ->
			Printf.printf "%s + %d O2 -> %s\n"
				start oxygen (string_of_side products)
		) combustion#get_incomplete_results;
		print_newline ()
	) [
		"CH4", [new Alkane.methane];
		"C2H6", [new Alkane.ethane];
		"C3H8", [new Alkane.propane];
		"CH4 + C2H6", [new Alkane.methane; new Alkane.ethane]
	]
