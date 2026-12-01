type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | U | None
type nucleotide = { p : phosphate; d : deoxyribose; n : nucleobase }
type helix = nucleotide list
type rna = nucleobase list

let generate_nucleotide base =
	{
		p = "phosphate";
		d = "deoxyribose";
		n = match base with
			| 'A' -> A
			| 'T' -> T
			| 'C' -> C
			| 'G' -> G
            | 'U' -> U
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

let rec generate_rna h : rna =
    match h with
	| [] -> []
	| element :: rest ->
		(match element.n with
        | A -> U
        | T -> A
        | C -> G
        | G -> C
        | _ -> None)
	    :: generate_rna rest

let () =
	let dna = [
		generate_nucleotide 'A';
		generate_nucleotide 'T';
		generate_nucleotide 'C';
		generate_nucleotide 'G';
		generate_nucleotide 'A'
	] in
	List.iter (fun base ->
		match base with
		| A -> print_char 'A'
		| U -> print_char 'U'
		| G -> print_char 'G'
		| C -> print_char 'C'
		| _ -> print_char '?'
	) (generate_rna dna);
	print_newline ();
	print_endline (string_of_bool (generate_rna [] = []))
