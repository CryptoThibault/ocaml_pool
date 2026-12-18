type 'a t =
	| Success of 'a
	| Failure of exn

let return value = Success value

let bind computation f =
	match computation with
	| Success value ->
		(try f value  with
		| error -> Failure error)
	| Failure error -> Failure error

let recover computation f =
	match computation with
	| Success value -> Success value
	| Failure error -> f error

let filter computation predicate =
	match computation with
	| Success value ->
		(match predicate value with
		| true -> Success value
		| false -> Failure (Invalid_argument "Predicate rejected value"))
	| Failure error -> Failure error

let flatten computation =
	match computation with
	| Success inner -> inner
	| Failure error -> Failure error
