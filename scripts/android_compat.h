/* Termux's clang targets Android API 24, where bionic does not declare
   getentropy (added in API 28). Goose's runtime calls it once for a few
   random bytes. This makes the same getrandom system call that getentropy
   itself makes, so behaviour and cost are unchanged. */
#include <stddef.h>
#include <unistd.h>
#include <sys/syscall.h>
static int gs_android_getentropy(void *buf, size_t n) {
    return syscall(SYS_getrandom, buf, n, 0) == (long)n ? 0 : -1;
}
#define getentropy gs_android_getentropy
