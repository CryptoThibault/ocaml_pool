let fibonacci n =
    let rec helper remaining first second =
        if remaining = 1 then
            second
        else
            helper (remaining - 1) second (first + second)
    in
    if n < 0 then
        -1
    else if n = 0 then
        0
    else
        helper n 0 1

let () =
	print_endline (string_of_int (fibonacci (-42)));
	print_endline (string_of_int (fibonacci 1));
	print_endline (string_of_int (fibonacci 3));
	print_endline (string_of_int (fibonacci 6));
	print_endline (string_of_int (fibonacci 9))
