Assembly source file `prodos.s` is a union of files from `AAA PRETTY FILES`
Assembled code matches byte-for-byte the contents of `PRODOS-1point7-binary`

Build assembler `asm` and generate a listing file

```
make
./asm prodos.s > listing
```

Compare assembled code with `PRODOS-1point7-binary`

```
make verify
```

Create `patchfile` of differences between the original source files and `prodos.s`

```
make patchfile
```
