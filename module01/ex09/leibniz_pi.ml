let leibniz_pi delta =
    let pi = 4. *. atan 1. in
    let rec helper index sum sign =
        let difference = 4. *. sum -. pi in
        let error =
            if difference < 0. then -. difference
            else difference
        in
        if  error <= delta then
            index
        else
            let term = sign /. (2. *. float_of_int index +. 1.) in
            helper (index + 1) (sum +. term) (-. sign)
    in
    if delta < 0. then -1
    else helper 0 0. 1.

let () =
	print_endline (string_of_int (leibniz_pi (-1.)));
	print_endline (string_of_int (leibniz_pi 1.));
	print_endline (string_of_int (leibniz_pi 0.1));
	print_endline (string_of_int (leibniz_pi 0.01));
	print_endline (string_of_int (leibniz_pi 0.001))
