type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | U | None
type nucleotide = { p : phosphate; d : deoxyribose; n : nucleobase }
type helix = nucleotide list
type rna = nucleobase list
type aminoacid =
	| Stop
	| Ala | Arg | Asn | Asp | Cys
	| Gln | Glu | Gly | His | Ile
	| Leu | Lys | Met | Phe | Pro
	| Ser | Thr | Trp | Tyr | Val
type protein = aminoacid list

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

let rec generate_bases_triplets (bases : rna) : (nucleobase * nucleobase * nucleobase) list =
	match bases with
	| first :: second :: third :: rest ->
		(first, second, third) :: generate_bases_triplets rest
	| _ -> []

let string_of_protein prot =
	let amino_to_string amino =
		match amino with
		| Ala -> "Alanine"
		| Arg -> "Arginine"
		| Asn -> "Asparagine"
		| Asp -> "Aspartique"
		| Cys -> "Cysteine"
		| Gln -> "Glutamine"
		| Glu -> "Glutamique"
		| Gly -> "Glycine"
		| His -> "Histidine"
		| Ile -> "Isoleucine"
		| Leu -> "Leucine"
		| Lys -> "Lysine"
		| Met -> "Methionine"
		| Phe -> "Phenylalanine"
		| Pro -> "Proline"
		| Ser -> "Serine"
		| Thr -> "Threonine"
		| Trp -> "Tryptophane"
		| Tyr -> "Tyrosine"
		| Val -> "Valine"
		| Stop -> "Stop"
	in
	let rec join remaining =
		match remaining with
		| [] -> ""
		| amino :: rest ->
			amino_to_string amino ^ join rest
	in
	join prot

let decode_arn rna_input : protein =
	let decode_triplet triplet =
		match triplet with
		| (U, A, A) | (U, A, G) | (U, G, A) -> Stop
		| (G, C, A) | (G, C, C) | (G, C, G) | (G, C, U) -> Ala
		| (A, G, A) | (A, G, G)
		| (C, G, A) | (C, G, C) | (C, G, G) | (C, G, U) -> Arg
		| (A, A, C) | (A, A, U) -> Asn
		| (G, A, C) | (G, A, U) -> Asp
		| (U, G, C) | (U, G, U) -> Cys
		| (C, A, A) | (C, A, G) -> Gln
		| (G, A, A) | (G, A, G) -> Glu
		| (G, G, A) | (G, G, C) | (G, G, G) | (G, G, U) -> Gly
		| (C, A, C) | (C, A, U) -> His
		| (A, U, A) | (A, U, C) | (A, U, U) -> Ile
		| (C, U, A) | (C, U, C) | (C, U, G) | (C, U, U)
		| (U, U, A) | (U, U, G) -> Leu
		| (A, A, A) | (A, A, G) -> Lys
		| (A, U, G) -> Met
		| (U, U, C) | (U, U, U) -> Phe
		| (C, C, C) | (C, C, A) | (C, C, G) | (C, C, U) -> Pro
		| (U, C, A) | (U, C, C) | (U, C, G) | (U, C, U)
		| (A, G, U) | (A, G, C) -> Ser
		| (A, C, A) | (A, C, C) | (A, C, G) | (A, C, U) -> Thr
		| (U, G, G) -> Trp
		| (U, A, C) | (U, A, U) -> Tyr
		| (G, U, A) | (G, U, C) | (G, U, G) | (G, U, U) -> Val
		| _ -> Stop
	in
	let rec translate triplets =
		match triplets with
		| [] -> []
		| triplet :: rest ->
			let amino = decode_triplet triplet in
			if amino = Stop then
				[]
			else
				amino :: translate rest
	in
	translate (generate_bases_triplets rna_input)

let life title =
	let rec print_rna bases =
		match bases with
		| [] -> ()
		| base :: rest ->
			print_char (match base with
				| A -> 'A'
				| U -> 'U'
				| C -> 'C'
				| G -> 'G'
				| _ -> '?');
			print_rna rest
	in
	let dna = generate_helix 30 in
	print_endline title;
	print_string "DNA: ";
	print_endline (helix_to_string dna);
	let messenger = generate_rna dna in
	print_string "RNA: ";
	print_rna messenger;
	print_newline ();
	let protein = decode_arn messenger in
	print_string "Protein: ";
	print_endline (string_of_protein protein)

let () =
	Random.self_init ();
	life "DNA to protein"
