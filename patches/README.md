# libidn2 patches

No source patches are required for libidn2 2.3.8 on z/OS.

Build notes:
- The build uses the official GNU release tarball
  (https://ftp.gnu.org/gnu/libidn/libidn2-2.3.8.tar.gz) instead of a git
  clone. The tarball already contains the `configure` script and the
  gperf/gengetopt-generated sources, so `./bootstrap` (which requires
  gperf and gengetopt, the latter unavailable in zopen) is skipped.
- `lt_cv_deplibs_check_method=pass_all` is passed to configure so that
  libtool accepts the zoslib `.o` files (celquopt.s.o, zoslib_env_hook.o)
  that zopen-build injects into LIBS/LDLIBS when linking libtool `.la`
  libraries.
