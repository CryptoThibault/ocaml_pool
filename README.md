# ocaml_pool

## Compiler et lancer l’exercice `ex00`

Depuis la racine du dépôt, lance les commandes suivantes avec `ocamlopt` installé.

```sh
cd module00/ex00
ocamlopt -o ex00 ft_test_sign.ml && rm -f ft_test_sign.cmi ft_test_sign.cmx ft_test_sign.o
./ex00
```

`-o ex00` donne son nom à l’exécutable. Si la compilation réussit, `rm` supprime les trois fichiers intermédiaires. Le programme affiche `Hello, world!`.
