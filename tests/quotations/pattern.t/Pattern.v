Require Import Camltac.Camltac.

(** Literals, pattern variables and wildcards. *)
Camltac Eval ocaml:{{ {%pattern| 1 + 1 |} }}.
Camltac Eval ocaml:{{ {%pattern| ?x + _ |} }}.

(** Antiquotations splice patterns, with and without the kind prefix. *)
Camltac Eval ocaml:{{
   let* p = {%pattern| ?x |} in
   let* q = {%pattern| S _ |} in
   {%pattern| (%{p}, %pattern:{q}) |}
}}.

(** Repeated use, and compound OCaml expressions. *)
Camltac Eval ocaml:{{
   let* two = {%pattern| 2 |} in
   let pick x _ = x in
   {%pattern| %{two} + %{two} + %{pick two 0} |}
}}.
