let () =
	let methane = new Alkane.methane in
	let ethane = new Alkane.ethane in
	List.iter (fun molecule -> print_endline molecule#to_string) [
		methane;
		ethane;
		new Alkane.propane;
		new Alkane.butane;
		new Alkane.octane
	];
	Printf.printf "CH4 = CH4 -> %b\n" (methane#equals (new Alkane.methane));
	Printf.printf "CH4 = C2H6 -> %b\n" (methane#equals ethane)
