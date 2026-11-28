# --------------------------------------------------------------------------
# AX_OPENSSL_VERSION
#
# Detect the OpenSSL / LibreSSL version in use from <openssl/opensslv.h>.
#
# Works with OpenSSL 1.0.2, 1.1.1, 3.x, 4.x and LibreSSL, including when
# cross-compiling (uses AC_COMPUTE_INT compile-time checks).
#
# Defined macros (prefixed with AFF_ to avoid colliding with OpenSSL 3+'s
# own OPENSSL_VERSION_MAJOR / MINOR / PATCH macros):
#   AFF_OPENSSL_VERSION_MAJOR
#   AFF_OPENSSL_VERSION_MINOR
#   AFF_OPENSSL_VERSION_PATCH
#
# Substituted variable:
#   OPENSSL_VERSION  (e.g. "3.0.13"; "unknown" when not determinable)
#
# Copyright (c) 2026 AFFLIB. Public domain / BSD-style, like the rest of AFFLIB.
# --------------------------------------------------------------------------
AC_DEFUN([AX_OPENSSL_VERSION],[
AC_LANG_PUSH([C])

AC_MSG_CHECKING([OpenSSL version])
AC_COMPUTE_INT([ax_openssl_major], [AFF_OSSL_MAJ], [
#include <openssl/opensslv.h>
#ifdef OPENSSL_VERSION_MAJOR
#define AFF_OSSL_MAJ OPENSSL_VERSION_MAJOR
#else
#define AFF_OSSL_MAJ ((OPENSSL_VERSION_NUMBER >> 28) & 0xF)
#endif
], [ax_openssl_major=""])

AC_COMPUTE_INT([ax_openssl_minor], [AFF_OSSL_MIN], [
#include <openssl/opensslv.h>
#ifdef OPENSSL_VERSION_MINOR
#define AFF_OSSL_MIN OPENSSL_VERSION_MINOR
#else
#define AFF_OSSL_MIN ((OPENSSL_VERSION_NUMBER >> 20) & 0xFF)
#endif
], [ax_openssl_minor=""])

AC_COMPUTE_INT([ax_openssl_patch], [AFF_OSSL_PAT], [
#include <openssl/opensslv.h>
#ifdef OPENSSL_VERSION_PATCH
#define AFF_OSSL_PAT OPENSSL_VERSION_PATCH
#else
#define AFF_OSSL_PAT ((OPENSSL_VERSION_NUMBER >> 12) & 0xFF)
#endif
], [ax_openssl_patch=""])

AC_LANG_POP([C])

if test -n "$ax_openssl_major" && test -n "$ax_openssl_minor" && test -n "$ax_openssl_patch" ; then
    OPENSSL_VERSION="${ax_openssl_major}.${ax_openssl_minor}.${ax_openssl_patch}"
    AC_MSG_RESULT([$OPENSSL_VERSION])
    AC_DEFINE_UNQUOTED([AFF_OPENSSL_VERSION_MAJOR],[$ax_openssl_major],[OpenSSL major version])
    AC_DEFINE_UNQUOTED([AFF_OPENSSL_VERSION_MINOR],[$ax_openssl_minor],[OpenSSL minor version])
    AC_DEFINE_UNQUOTED([AFF_OPENSSL_VERSION_PATCH],[$ax_openssl_patch],[OpenSSL patch version])
else
    OPENSSL_VERSION=unknown
    AC_MSG_RESULT([unknown])
fi
AC_SUBST([OPENSSL_VERSION])
])dnl AX_OPENSSL_VERSION
