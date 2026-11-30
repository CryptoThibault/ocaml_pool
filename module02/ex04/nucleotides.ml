type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | None
type nucleotide = { p : phosphate; d : deoxyribose; n : nucleobase }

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

let () =
	ignore (generate_nucleotide 'A');
	print_endline "A -> generated";
	ignore (generate_nucleotide 'T');
	print_endline "T -> generated";
	ignore (generate_nucleotide 'C');
	print_endline "C -> generated";
	ignore (generate_nucleotide 'G');
	print_endline "G -> generated";
	ignore (generate_nucleotide '?');
	print_endline "? -> generated"
