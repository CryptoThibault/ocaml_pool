let () =
	let hydrogen = new Atom.hydrogen in
	let oxygen = new Atom.oxygen in
	List.iter (fun atom -> print_endline atom#to_string) [
		hydrogen;
		new Atom.lithium;
		new Atom.carbon;
		new Atom.nitrogen;
		oxygen;
		new Atom.sulfur
	];
	Printf.printf "H = H -> %b\n" (hydrogen#equals (new Atom.hydrogen));
	Printf.printf "H = O -> %b\n" (hydrogen#equals oxygen)
