PROG = shell-glossary
build: ./$(PROG)

DESTDIR =
PREFIX  = /usr/local
BINDIR  = $(PREFIX)/bin
MAN1DIR = $(PREFIX)/share/man/man1

# A 'FORCE' prerequisite to always run a certain target. Similar to a target
# defined in `.PHONY`.
FORCE:

./$(PROG): ./src/abspath \
           ./src/arg_save \
           ./src/arg_set \
           ./src/assert \
           ./src/ccount \
           ./src/ccount_posix \
           ./src/confirm_cont \
           ./src/count_dir \
           ./src/count_dir_dot \
           ./src/count_file \
           ./src/count_file_dot \
           ./src/count_obj \
           ./src/count_obj_dot \
           ./src/err \
           ./src/esc_sed \
           ./src/fed \
           ./src/file_preload \
           ./src/fline \
           ./src/fmode_octal \
           ./src/for_fline \
           ./src/for_ifs \
           ./src/for_pchunk \
           ./src/for_pchunk_find \
           ./src/for_pchunk_find_rev \
           ./src/for_pchunk_rev \
           ./src/for_sline \
           ./src/ftype \
           ./src/info \
           ./src/libfile \
           ./src/map \
           ./src/map_find \
           ./src/map_find_rev \
           ./src/map_rev \
           ./src/map_try \
           ./src/map_try_rev \
           ./src/mask_check \
           ./src/mask_set \
           ./src/mask_unset \
           ./src/num_to_char \
           ./src/opd_max \
           ./src/opd_min \
           ./src/opt \
           ./src/opt_err \
           ./src/opt_invalid \
           ./src/opt_long \
           ./src/path_spec \
           ./src/path_spec_fs \
           ./src/path_spec_static \
           ./src/path_strip \
           ./src/replchar \
           ./src/replchar_posix \
           ./src/replstr_sed_posix \
           ./src/sline \
           ./src/sq_arg \
           ./src/sq_arg_extract
	@sh ./scripts/build.sh "$(PROG)" $^

clean: FORCE
	rm -fv ./$(PROG)

# Note: `install` is not POSIX and the `-D` option is not portable.
#
# Leverages the timestamp checking capability of `make` to individually decide
# whether to install all or some of the associated program files.
install: $(DESTDIR)$(BINDIR)/$(PROG) \
         $(DESTDIR)$(MAN1DIR)/$(PROG).1
$(DESTDIR)$(BINDIR)/$(PROG): ./$(PROG)
	install -Dm755 $< $@
$(DESTDIR)$(MAN1DIR)/$(PROG).1: ./doc/$(PROG).1
	install -Dm644 $< $@

rel: FORCE
	@test -n "$(REL)" || { echo 'REL is empty'; exit 2; }
	@test -n "$(PRE)" || { echo 'PRE is empty'; exit 2; }
	@test -n "$(NEWS)" || { echo 'NEWS is empty'; exit 2; }
	sh ./scripts/rel.sh "$(REL)" "$(PRE)" "$(NEWS)" "$(EDIT)"

rel_commit: FORCE
	@test -n "$(NEWS)" || { echo 'NEWS is empty'; exit 2; }
	sh ./scripts/rel_commit.sh "$(NEWS)"

srcs: FORCE
	sh ./scripts/srcs.sh

uninstall: FORCE
	rm -fv $(DESTDIR)$(BINDIR)/$(PROG)
	rm -fv $(DESTDIR)$(MAN1DIR)/$(PROG).1
