all := libnd-fight

LDLIBS-libnd-fight := -lxylem

FOLDER := nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-fight-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-fight-Windows := -lstele
LDFLAGS-libnd-fight-Windows := -Wl,--export-all-symbols

-include ttypt/include.mk
