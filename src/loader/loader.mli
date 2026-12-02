(** Loading of shared libraries ([.cmxs]/[.cma]) using {!Dynlink}. *)

open Camltac_workspace

(** {1 Loading shared libraries} *)

val is_linked : Build_file.t -> bool
(** [is_linked file] returns [true] if the file is dynlinked in the current
    program. *)

val linked_units : unit -> CString.Set.t
(** [linked_units ()] returns the set of compilation units dynlinked in the
    current process. *)

val is_initialized : Build_file.t -> bool
(** [is_initialized file] returns [true] if the file's initializers
    finished executing. *)

val initialized_units : unit -> CString.Set.t
(** [initialized_units ()] returns the set of compilation units whose
    initializers correctly finished executing. *)

val load_file : ?dependencies:string list -> [`Public | `Private] -> Build_file.t -> unit
(** [load_file ?dependencies file] loads the given compiled file into the current Rocq
    context.

    @param dependencies (default = [[]])
      List of dependencies of the file to load before.

    @param public
      If [`Public], the compilation unit is available to subsequently loaded files.
 *)
