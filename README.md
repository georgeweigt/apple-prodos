Assembly source file `prodos.s` is a union of files from `prodos-orig`.
Assembled code matches byte-for-byte the contents of `prodos-1.7.bin`.

Build assembler `asm` and generate a listing file

```
make
./asm prodos.s > listing
```

Compare assembled code with `prodos-1.7.bin'

```
make verify
```

Create `patchfile` of differences between the original source files and `prodos.s`

```
make patchfile
```
