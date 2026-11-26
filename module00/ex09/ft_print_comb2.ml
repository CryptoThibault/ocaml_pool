let ft_print_comb2 () =
	let rec ft_print_one x y =
		if y <= 99 then begin
			if x < 10 then print_int 0;
			print_int x;
			print_char ' ';
			if y < 10 then print_int 0;
			print_int y;
			if not (x = 98 && y = 99) then begin
				print_char ',';
				print_char ' ';
			end;
			ft_print_one x (y + 1)
		end
		else if x <= 98 then
			ft_print_one (x + 1) (x + 2)
	in
	ft_print_one 0 1;
	print_char '\n'

let () =
	ft_print_comb2 ()