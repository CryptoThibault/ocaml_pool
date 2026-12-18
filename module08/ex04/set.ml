type 'a t = 'a list

let return value = [value]

let bind set f =
	List.fold_left (fun result element ->
		List.sort_uniq compare (result @ f element)
	) [] set

let union first second = List.sort_uniq compare (first @ second)

let inter first second = List.filter (fun element ->
	List.mem element second) first

let diff first second = List.filter (fun element ->
	not (List.mem element second)) first

let filter set predicate = List.filter predicate set

let foreach set f = List.iter f set

let for_all set predicate = List.for_all predicate set

let exists set predicate = List.exists predicate set
