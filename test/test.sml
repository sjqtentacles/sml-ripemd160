structure Tests =
struct

  (* Raw 20-byte digest rendered as lowercase hex, for cross-checking that
     `digest` and `hexDigest` agree. *)
  fun rawHex s =
    String.map Char.toLower
      (String.concat
        (List.map
          (fn c => StringCvt.padLeft #"0" 2 (Int.fmt StringCvt.HEX (Char.ord c)))
          (String.explode s)))

  fun repeat (n, s) = String.concat (List.tabulate (n, fn _ => s))

  val millionA = repeat (1000000, "a")

  fun runAll () =
    let
      (* ---- Official RIPEMD-160 test vectors ---- *)
      val () = Harness.section "RIPEMD-160 official vectors"
      val () = Harness.checkString "empty string"
                 ("9c1185a5c5e9fc54612808977ee8f548b2258d31",
                  Ripemd160.hexDigest "")
      val () = Harness.checkString "abc"
                 ("8eb208f7e05d987a9b044a8e98c6b087f15a0bfc",
                  Ripemd160.hexDigest "abc")
      val () = Harness.checkString "message digest"
                 ("5d0689ef49d2fae572b881b123a85ffa21595f36",
                  Ripemd160.hexDigest "message digest")
      val () = Harness.checkString "a..z"
                 ("f71c27109c692c1b56bbdceb5b9d2865b3708dbc",
                  Ripemd160.hexDigest "abcdefghijklmnopqrstuvwxyz")
      val () = Harness.checkString "A..Za..z0..9"
                 ("b0e20b6e3116640286ed3a87a5713079b21f5189",
                  Ripemd160.hexDigest
                    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789")
      val () = Harness.checkString "8x 1234567890"
                 ("9b752e45573d4b39f4dbd3323cab82bf63326bfb",
                  Ripemd160.hexDigest (repeat (8, "1234567890")))
      val () = Harness.checkString "one million a"
                 ("52783243c1697bdbe16d37f97f68f08325dc1528",
                  Ripemd160.hexDigest millionA)

      (* ---- Raw digest shape & agreement with hexDigest ---- *)
      val () = Harness.section "Raw digest"
      val () = Harness.checkInt "digest length is 20 bytes"
                 (20, String.size (Ripemd160.digest "abc"))
      val () = Harness.checkInt "empty digest length is 20 bytes"
                 (20, String.size (Ripemd160.digest ""))
      val () = Harness.checkString "digest matches hexDigest (abc)"
                 (Ripemd160.hexDigest "abc", rawHex (Ripemd160.digest "abc"))
      val () = Harness.checkString "digest matches hexDigest (empty)"
                 (Ripemd160.hexDigest "", rawHex (Ripemd160.digest ""))

      (* ---- Block-boundary cases ---- *)
      val () = Harness.section "Block boundaries"
      (* 55 bytes: largest message that still fits length in the first block. *)
      val () = Harness.checkInt "55-byte input digest length"
                 (20, String.size (Ripemd160.digest (repeat (55, "a"))))
      (* 56 bytes: forces a second padding block. *)
      val () = Harness.checkInt "56-byte input digest length"
                 (20, String.size (Ripemd160.digest (repeat (56, "a"))))
      (* 64 bytes: exactly one full block before padding. *)
      val () = Harness.checkInt "64-byte input digest length"
                 (20, String.size (Ripemd160.digest (repeat (64, "a"))))
    in
      Harness.run ()
    end

  val run = runAll
end
