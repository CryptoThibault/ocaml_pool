type 'a ft_ref = { mutable contents : 'a }

let return value = { contents = value }

let get reference = reference.contents

let set reference value = reference.contents <- value

let bind reference f = f (get reference)

let () =
	let first = return 10 in
	let second = return 10 in
	print_int (get first);
	print_newline ();
	set first 20;
	print_int (get first);
	print_newline ();
	print_int (get second);
	print_newline ();
	let transformed = bind first (fun value -> return (string_of_int value ^ "!")) in
	print_endline (get transformed);
	print_int (get first);
	print_newline ();
	let text = return "hello" in
	set text "world";
	print_endline (get text)
