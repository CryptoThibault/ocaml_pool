let ft_print_comb () =
	let rec ft_print_one x y z =
		if z <= 9 then begin
			print_int x;
			print_int y;
			print_int z;
			if not (x = 7 && y = 8 && z = 9) then
				print_string ", ";
			ft_print_one x y (z + 1)
		end
		else if y <= 8 then
			ft_print_one x (y + 1) (y + 2)
		else if x <= 7 then
			ft_print_one (x + 1) (x + 2) (x + 3)
	in
	ft_print_one 0 1 2;
	print_string "\n"

let () =
	ft_print_comb ()