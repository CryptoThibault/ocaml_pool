class ['a] army = object
	val members : 'a list = []

	method get_members = members

	method add (member : 'a) = {< members = member :: members >}

	method delete =
        match members with
        | [] -> {< members = [] >}
        | _ :: rest -> {< members = rest >}
end
