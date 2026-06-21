# sml-ripemd160

[![CI](https://github.com/sjqtentacles/sml-ripemd160/actions/workflows/ci.yml/badge.svg)](https://github.com/sjqtentacles/sml-ripemd160/actions/workflows/ci.yml)

RIPEMD-160 cryptographic hash in pure Standard ML.

RIPEMD-160 is the 160-bit member of the RIPEMD family (Dobbertin, Bosselaers,
Preneel, 1996) — the little-endian sibling of the SHA family. It is best known
today as the inner hash of Bitcoin's **`hash160`** (`RIPEMD160(SHA256(x))`),
which turns a public key into an address. This library is a single,
self-contained `Ripemd160` structure over the Basis library, with no
dependencies, no FFI, no threads, and no clock — same bytes in, same bytes out,
every time.

Verified against the **official RIPEMD-160 test vectors** on **MLton** and
**Poly/ML**; the suite produces byte-for-byte identical output across both
compilers.

## API

```sml
structure Ripemd160 : sig
  val digest    : string -> string   (* raw 20-byte digest *)
  val hexDigest : string -> string   (* 40-char lowercase hex *)
end
```

`digest` returns the raw 20-byte hash as a `string` of bytes; `hexDigest`
returns the same value as 40 lowercase hexadecimal characters. Both treat the
input as an opaque byte string (a `string` of 8-bit `char`s).

### Example

```sml
val () = print (Ripemd160.hexDigest "" ^ "\n")
(* 9c1185a5c5e9fc54612808977ee8f548b2258d31 *)
val () = print (Ripemd160.hexDigest "abc" ^ "\n")
(* 8eb208f7e05d987a9b044a8e98c6b087f15a0bfc *)
val () = print (Ripemd160.hexDigest "The quick brown fox jumps over the lazy dog" ^ "\n")
(* 37f332f68db77bd9d7edd4969571ad671cf9dd3b *)
```

See [`examples/demo.sml`](examples/demo.sml); run it with `make example`.

## Build & test

Requires [MLton](http://mlton.org/) and/or [Poly/ML](https://polyml.org/).

```sh
make test        # build + run the suite under MLton
make test-poly   # run the suite under Poly/ML
make all-tests   # both
make example     # build + run the demo
make clean
```

## Installing with smlpkg

```sh
smlpkg add github.com/sjqtentacles/sml-ripemd160
smlpkg sync
```

Reference `lib/github.com/sjqtentacles/sml-ripemd160/ripemd160.mlb` from your own
`.mlb` (MLton / MLKit), or feed `sources.mlb` to `tools/polybuild` (Poly/ML).

## Layout

```
sml.pkg                                          smlpkg manifest
Makefile                                         MLton + Poly/ML targets
.github/workflows/ci.yml                         CI: MLton + Poly/ML
lib/github.com/sjqtentacles/sml-ripemd160/
  ripemd160.sig    RIPEMD160 signature
  ripemd160.sml    RIPEMD-160 implementation (Word32, little-endian)
  sources.mlb      ordered source list
  ripemd160.mlb    public basis
examples/
  demo.sml         prints a few hex digests
test/
  harness.sml      shared assertion harness
  test.sml         official-vector suite (14 checks)
  entry.sml / main.sml
tools/polybuild    Poly/ML build wrapper
```

## Tests

14 deterministic checks against the official RIPEMD-160 test vectors published
on [the RIPEMD-160 page](https://homes.esat.kuleuven.be/~bosselae/ripemd160.html)
(empty string, `"abc"`, `"message digest"`, `"a".."z"`, the mixed
alphanumeric string, 8 × `"1234567890"`, and the one-million-`a` vector), plus
`digest`/`hexDigest` agreement and block-boundary length checks. Run
`make all-tests` to verify identical output under both compilers.

## License

MIT. See [LICENSE](LICENSE).
