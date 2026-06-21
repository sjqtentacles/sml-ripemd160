(* demo.sml - print RIPEMD-160 hex digests of a few strings. *)

fun show s =
  print ("RIPEMD160(\"" ^ s ^ "\") = " ^ Ripemd160.hexDigest s ^ "\n")

val () =
  ( show ""
  ; show "abc"
  ; show "message digest"
  ; show "The quick brown fox jumps over the lazy dog"
  )
