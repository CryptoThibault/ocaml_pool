module StringKey = struct
	type t = string

	let equal first second = first = second

	let hash text =
		let rec loop index current =
			if index = String.length text then
				current
			else begin
				let character = String.get text index in
				let next = (current * 31 + Hashtbl.hash character) land 0x3fffffff in
				loop (index + 1) next
			end
		in
		loop 0 0
end

module StringHashtbl = Hashtbl.Make(StringKey)

let () =
	let ht = StringHashtbl.create 5 in
	let values = [ "Hello"; "world"; "42"; "Ocaml"; "H" ] in
	let pairs = List.map (fun s -> (s, String.length s)) values in
	List.iter (fun (k, v) -> StringHashtbl.add ht k v) pairs;
	StringHashtbl.iter (fun k v -> Printf.printf "k = \"%s\", v = %d\n" k v) ht
