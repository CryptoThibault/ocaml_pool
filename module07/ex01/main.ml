let () =
	let water = new Molecule.water in
	let carbon_dioxide = new Molecule.carbon_dioxide in
	List.iter (fun molecule -> print_endline molecule#to_string) [
		water;
		carbon_dioxide;
		new Molecule.sulfuric_acid;
		new Molecule.caffeine;
		new Molecule.lithium_carbonate
	];
	Printf.printf "H2O = H2O -> %b\n" (water#equals (new Molecule.water));
	Printf.printf "H2O = CO2 -> %b\n" (water#equals carbon_dioxide)
