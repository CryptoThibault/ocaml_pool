type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | None
type nucleotide = { p : phosphate; d : deoxyribose; n : nucleobase }
type helix = nucleotide list

let generate_nucleotide base =
	{
		p = "phosphate";
		d = "deoxyribose";
		n = match base with
			| 'A' -> A
			| 'T' -> T
			| 'C' -> C
			| 'G' -> G
			| _ -> None
	}

let rec generate_helix n : helix =
	if n > 0 then begin
		generate_nucleotide (
			match Random.int 4 with
			| 0 -> 'A'
			| 1 -> 'T'
			| 2 -> 'C'
			| 3 -> 'G'
			| _ -> '?'
		)
		:: generate_helix (n - 1)
	end
	else
		[]

let rec helix_to_string h =
	match h with
	| [] -> ""
	| element :: rest ->
		let text =
			match element.n with
			| A -> "A"
			| T -> "T"
			| C -> "C"
			| G -> "G"
			| _ -> "?"
		in
		text ^ helix_to_string rest

let rec complementary_helix h : helix =
	match h with
	| [] -> []
	| element :: rest ->
		generate_nucleotide (
			match element.n with
			| A -> 'T'
			| T -> 'A'
			| C -> 'G'
			| G -> 'C'
			| _ -> '?'
		)
		:: complementary_helix rest

let () =
	Random.self_init ();
	print_endline (helix_to_string (generate_helix 0));
	print_endline (helix_to_string (generate_helix 20));
	print_endline (helix_to_string (generate_helix 20));
	let sample = [generate_nucleotide 'A'; generate_nucleotide 'T';
		generate_nucleotide 'C'; generate_nucleotide 'G'] in
	print_endline (helix_to_string sample);
	print_endline (helix_to_string (complementary_helix sample));
	print_endline (helix_to_string (complementary_helix []))
