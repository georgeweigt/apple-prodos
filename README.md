File `prodos.s` is a unified version of `MLI.pretty` from `AAA PRETTY FILES`.
Driver files not included in `MLI.pretty` are also not in `prodos.s`.

Build `asm` and generate a listing file

```
make
./asm prodos.s > listing
```

Compare assembled code with `PRODOS-1point7-binary`

```
make verify
```

Create `patchfile` of differences between `AAA PRETTY FILES` and `prodos.s`

```
make patchfile
```
