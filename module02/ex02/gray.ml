let gray n =
	let first = String.make n '0' in
	let rec switch current len rev =
		if len > 0 then
			if rev then begin
				switch (current ^ "1") (len - 1) false;
				switch (current ^ "0") (len - 1) true
			end
			else begin
				switch (current ^ "0") (len - 1) false;
				switch (current ^ "1") (len - 1) true
			end
		else begin
			if current <> first then
				print_char ' ';
			print_string current
		end
	in
	switch "" n false;
	print_char '\n'

let () =
	gray 1;
	gray 2;
	gray 3
