open Arithmetic

module Calc_int = Calc (INT)
module Calc_float = Calc (FLOAT)

let () =
	print_endline (string_of_int (Calc_int.power 3 3));
	print_endline (string_of_float (Calc_float.power 3.0 3));
	print_endline (string_of_int (Calc_int.mul (Calc_int.add 20 1) 2));
	print_endline (string_of_float (Calc_float.mul (Calc_float.add 20.0 1.0) 2.0));
	print_newline ();
	Printf.printf "INT.add 20 1 -> %d\n" (Calc_int.add 20 1);
	Printf.printf "INT.sub 3 5 -> %d\n" (Calc_int.sub 3 5);
	Printf.printf "INT.mul 6 7 -> %d\n" (Calc_int.mul 6 7);
	Printf.printf "INT.div 7 2 -> %d\n" (Calc_int.div 7 2);
	Printf.printf "INT.power 3 1 -> %d\n" (Calc_int.power 3 1);
	Printf.printf "INT.power 3 3 -> %d\n" (Calc_int.power 3 3);
	Printf.printf "INT.fact 0 -> %d\n" (Calc_int.fact 0);
	Printf.printf "INT.fact 5 -> %d\n" (Calc_int.fact 5);
	print_newline ();
	Printf.printf "FLOAT.add 20.5 1. -> %g\n" (Calc_float.add 20.5 1.);
	Printf.printf "FLOAT.sub 3. 5.5 -> %g\n" (Calc_float.sub 3. 5.5);
	Printf.printf "FLOAT.mul 2.5 4. -> %g\n" (Calc_float.mul 2.5 4.);
	Printf.printf "FLOAT.div 7. 2. -> %g\n" (Calc_float.div 7. 2.);
	Printf.printf "FLOAT.power 3. 1 -> %g\n" (Calc_float.power 3. 1);
	Printf.printf "FLOAT.power 3. 3 -> %g\n" (Calc_float.power 3. 3);
	Printf.printf "FLOAT.fact 0. -> %g\n" (Calc_float.fact 0.);
	Printf.printf "FLOAT.fact 5. -> %g\n" (Calc_float.fact 5.)
