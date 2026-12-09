/* cas-only loader experiment. The OEM algorithm and its parameters are unchanged. */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <errno.h>
#include <limits.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include "monopan_protocol.h"
#ifndef MONOPAN_HOST_TEST
#include <android/dlext.h>
#endif

static const char *last_dlerror(void) {
    const char *error = dlerror();
    return error ? error : "no linker diagnostic";
}

#ifndef MONOPAN_HOST_TEST
typedef struct android_namespace_t Namespace;
typedef Namespace *(*GetNamespace)(const char *);
typedef Namespace *(*CreateNamespace)(const char *, const char *, const char *, uint64_t, const char *, Namespace *);
typedef bool (*LinkNamespaces)(Namespace *, Namespace *, const char *);
typedef int (*IonOpen)(void);
typedef int (*IonClose)(int);
typedef int (*IonAllocFd)(int, size_t, size_t, unsigned int, unsigned int, int *);

static Namespace *algorithm_namespace;
static void *sphal_ion_library;
static IonOpen ion_open_fn;
static IonClose ion_close_fn;
static IonAllocFd ion_alloc_fd_fn;

static bool probe_qcom_ion(void) {
    enum { PROBE_BYTES = 128 * 1024, PROBE_ALIGNMENT = 4096 };
    const unsigned int heap_mask = 0x02000000;
    const unsigned int flags = 1;
    int ion_fd = -1, dma_fd = -1;
    void *mapping = MAP_FAILED;
    bool success = false;

    ion_fd = ion_open_fn();
    if (ion_fd < 0) {
        int error = errno;
        fprintf(stderr, "CasMonopanBridge: ion_open failed rc=%d errno=%d (%s)\n",
                ion_fd, error, strerror(error));
        goto cleanup;
    }
    fprintf(stderr, "CasMonopanBridge: ion_open fd=%d\n", ion_fd);

    errno = 0;
    int allocation = ion_alloc_fd_fn(ion_fd, PROBE_BYTES, PROBE_ALIGNMENT,
                                    heap_mask, flags, &dma_fd);
    if (allocation != 0 || dma_fd < 0) {
        int error = errno;
        fprintf(stderr,
                "CasMonopanBridge: ion_alloc_fd failed rc=%d dma_fd=%d bytes=%u align=%u heap=0x%08x flags=0x%x errno=%d (%s)\n",
                allocation, dma_fd, (unsigned)PROBE_BYTES, (unsigned)PROBE_ALIGNMENT, heap_mask,
                flags, error, strerror(error));
        goto cleanup;
    }
    fprintf(stderr,
            "CasMonopanBridge: ion_alloc_fd ok dma_fd=%d bytes=%u align=%u heap=0x%08x flags=0x%x\n",
            dma_fd, (unsigned)PROBE_BYTES, (unsigned)PROBE_ALIGNMENT, heap_mask, flags);

    mapping = mmap(NULL, PROBE_BYTES, PROT_READ | PROT_WRITE, MAP_SHARED, dma_fd, 0);
    if (mapping == MAP_FAILED) {
        int error = errno;
        fprintf(stderr, "CasMonopanBridge: ION probe mmap failed fd=%d errno=%d (%s)\n",
                dma_fd, error, strerror(error));
        goto cleanup;
    }
    memset(mapping, 0xA5, PROBE_BYTES);
    const volatile unsigned char *bytes = (const volatile unsigned char *)mapping;
    if (bytes[0] != 0xA5 || bytes[PROBE_BYTES - 1] != 0xA5) {
        fprintf(stderr, "CasMonopanBridge: ION probe mmap readback mismatch\n");
        goto cleanup;
    }
    fprintf(stderr, "CasMonopanBridge: ION probe mmap/memset/readback ok bytes=%u\n",
            (unsigned)PROBE_BYTES);
    success = true;

cleanup:
    if (mapping != MAP_FAILED) {
        if (munmap(mapping, PROBE_BYTES) != 0) {
            int error = errno;
            fprintf(stderr, "CasMonopanBridge: ION probe munmap failed errno=%d (%s)\n",
                    error, strerror(error));
            success = false;
        } else {
            fprintf(stderr, "CasMonopanBridge: ION probe mapping released\n");
        }
    }
    if (dma_fd >= 0) {
        /* Do not retry close(EINTR): on Android the fd may already be released. */
        if (close(dma_fd) != 0) {
            int error = errno;
            fprintf(stderr, "CasMonopanBridge: ION probe dma fd close failed fd=%d errno=%d (%s)\n",
                    dma_fd, error, strerror(error));
            success = false;
        } else {
            fprintf(stderr, "CasMonopanBridge: ION probe dma fd released fd=%d\n", dma_fd);
        }
    }
    if (ion_fd >= 0) {
        if (ion_close_fn(ion_fd) != 0) {
            int error = errno;
            fprintf(stderr, "CasMonopanBridge: ion_close failed fd=%d errno=%d (%s)\n",
                    ion_fd, error, strerror(error));
            success = false;
        } else {
            fprintf(stderr, "CasMonopanBridge: ion fd released fd=%d\n", ion_fd);
        }
    }
    return success;
}

static bool prepare_namespace(const char *algorithm_path) {
    char directory[PATH_MAX];
    if (algorithm_path[0] != '/' || strlen(algorithm_path) >= sizeof(directory)) {
        fprintf(stderr, "CasMonopanBridge: algorithm path must be absolute and bounded\n");
        return false;
    }
    strcpy(directory, algorithm_path);
    char *slash = strrchr(directory, '/');
    if (!slash || slash == directory) return false;
    *slash = '\0';

    void *android_dl = dlopen("libdl_android.so", RTLD_NOW | RTLD_LOCAL);
    if (!android_dl) {
        fprintf(stderr, "CasMonopanBridge: libdl_android: %s\n", last_dlerror());
        return false;
    }
    GetNamespace get_namespace = (GetNamespace)dlsym(android_dl, "android_get_exported_namespace");
    CreateNamespace create_namespace = (CreateNamespace)dlsym(android_dl, "android_create_namespace");
    LinkNamespaces link_namespaces = (LinkNamespaces)dlsym(android_dl, "android_link_namespaces");
    if (!get_namespace || !create_namespace || !link_namespaces) {
        fprintf(stderr, "CasMonopanBridge: required ROM namespace API absent\n");
        return false;
    }
    Namespace *sphal = get_namespace("sphal");
    fprintf(stderr, "CasMonopanBridge: exported sphal=%p default=%p\n", (void *)sphal, (void *)get_namespace("default"));
    if (!sphal) return false;

    /* ISOLATED=1. Only the APK lib directory is searchable/permitted here.
       A NULL parent/TO namespace means the caller/default namespace on this ROM;
       unlike TO, a NULL FROM namespace is explicitly rejected by its linker. */
    algorithm_namespace = create_namespace("cas_monopan_bridge", directory, directory, 1, directory, NULL);
    if (!algorithm_namespace) {
        fprintf(stderr, "CasMonopanBridge: create namespace: %s\n", last_dlerror());
        return false;
    }
    if (!link_namespaces(algorithm_namespace, NULL, "libc.so:libm.so:libdl.so:liblog.so")) {
        fprintf(stderr, "CasMonopanBridge: link public dependencies: %s\n", last_dlerror());
        return false;
    }
    if (!link_namespaces(algorithm_namespace, sphal, "libOpenCL.so:libcdsprpc.so")) {
        fprintf(stderr, "CasMonopanBridge: link OEM dependencies: %s\n", last_dlerror());
        return false;
    }

    /* Keep the actual OEM OpenCL shim and its dependencies in the OEM namespace.
       A later absolute-path dlopen by Monopan must traverse the allowlisted link. */
    android_dlextinfo vendor = { .flags = ANDROID_DLEXT_USE_NAMESPACE, .library_namespace = sphal };
    void *opencl = android_dlopen_ext("libOpenCL.so", RTLD_NOW | RTLD_LOCAL, &vendor);
    if (!opencl) {
        fprintf(stderr, "CasMonopanBridge: OEM OpenCL load: %s\n", last_dlerror());
        return false;
    }
    void *platforms = dlsym(opencl, "clGetPlatformIDs");
    void *devices = dlsym(opencl, "clGetDeviceIDs");
    if (!platforms || !devices) {
        fprintf(stderr, "CasMonopanBridge: OEM OpenCL entry points absent\n");
        return false;
    }
    Dl_info info = {0};
    dladdr(platforms, &info);
    fprintf(stderr, "CasMonopanBridge: OEM OpenCL mapped=%s\n", info.dli_fname ? info.dli_fname : "unknown");
    /* Test the exact absolute path named by the observed Monopan failure. This
       must reuse the OEM object through the link, rather than loading a copy. */
    android_dlextinfo own = { .flags = ANDROID_DLEXT_USE_NAMESPACE, .library_namespace = algorithm_namespace };
    void *through_link = android_dlopen_ext("/system/vendor/lib64/libOpenCL.so", RTLD_NOW | RTLD_LOCAL, &own);
    if (!through_link) {
        fprintf(stderr, "CasMonopanBridge: absolute OEM OpenCL route: %s\n", last_dlerror());
        return false;
    }
    if (dlsym(through_link, "clGetPlatformIDs") != platforms) {
        fprintf(stderr, "CasMonopanBridge: absolute route did not reuse OEM OpenCL\n");
        return false;
    }
    fprintf(stderr, "CasMonopanBridge: exact absolute OEM OpenCL route ready\n");

    /* Monopan's DMA allocator calls dlopen("libion.so") in its isolated APK
       namespace. Preload the OEM implementation in sphal, then prove that the
       exact soname resolves to the same object and function pointers through
       the namespace link before running a real 128 KiB allocation probe. */
    android_dlextinfo ion_vendor = {
        .flags = ANDROID_DLEXT_USE_NAMESPACE,
        .library_namespace = sphal
    };
    sphal_ion_library = android_dlopen_ext("libion.so", RTLD_NOW | RTLD_LOCAL, &ion_vendor);
    if (!sphal_ion_library) {
        fprintf(stderr, "CasMonopanBridge: sphal libion.so load: %s\n", last_dlerror());
        return false;
    }
    ion_open_fn = (IonOpen)dlsym(sphal_ion_library, "ion_open");
    ion_close_fn = (IonClose)dlsym(sphal_ion_library, "ion_close");
    ion_alloc_fd_fn = (IonAllocFd)dlsym(sphal_ion_library, "ion_alloc_fd");
    if (!ion_open_fn || !ion_close_fn || !ion_alloc_fd_fn) {
        fprintf(stderr,
                "CasMonopanBridge: sphal libion.so missing symbols ion_open=%d ion_close=%d ion_alloc_fd=%d\n",
                ion_open_fn != NULL, ion_close_fn != NULL, ion_alloc_fd_fn != NULL);
        return false;
    }
    Dl_info ion_info = {0};
    dladdr((void *)ion_open_fn, &ion_info);
    fprintf(stderr, "CasMonopanBridge: sphal libion.so mapped=%s\n",
            ion_info.dli_fname ? ion_info.dli_fname : "unknown");

    /* On cas Android 13 sphal forwards libion to the exported VNDK namespace.
       Namespace links are not transitive: a link to sphal cannot re-export it.
       Link only this soname directly to its observed owning namespace. */
    Namespace *ion_namespace = sphal;
    if (ion_info.dli_fname &&
        strncmp(ion_info.dli_fname, "/apex/com.android.vndk.", 23) == 0) {
        ion_namespace = get_namespace("vndk");
        if (!ion_namespace) {
            fprintf(stderr, "CasMonopanBridge: observed VNDK libion owner unavailable\n");
            return false;
        }
    }
    if (!link_namespaces(algorithm_namespace, ion_namespace, "libion.so")) {
        fprintf(stderr, "CasMonopanBridge: link observed libion owner: %s\n", last_dlerror());
        return false;
    }
    fprintf(stderr, "CasMonopanBridge: direct libion owner route=%s\n",
            ion_namespace == sphal ? "sphal" : "vndk");

    void *ion_through_link = android_dlopen_ext("libion.so", RTLD_NOW | RTLD_LOCAL, &own);
    if (!ion_through_link) {
        fprintf(stderr, "CasMonopanBridge: isolated libion.so route: %s\n", last_dlerror());
        return false;
    }
    void *linked_ion_open = dlsym(ion_through_link, "ion_open");
    void *linked_ion_close = dlsym(ion_through_link, "ion_close");
    void *linked_ion_alloc_fd = dlsym(ion_through_link, "ion_alloc_fd");
    if (linked_ion_open != (void *)ion_open_fn ||
        linked_ion_close != (void *)ion_close_fn ||
        linked_ion_alloc_fd != (void *)ion_alloc_fd_fn) {
        fprintf(stderr, "CasMonopanBridge: isolated libion.so route did not reuse sphal functions\n");
        return false;
    }
    fprintf(stderr, "CasMonopanBridge: exact isolated libion.so route ready\n");
    if (!probe_qcom_ion()) {
        fprintf(stderr, "CasMonopanBridge: Qcom ION DMA probe failed\n");
        return false;
    }
    fprintf(stderr, "CasMonopanBridge: Qcom ION DMA probe passed; probe resources released\n");
    return true;
}

static void *load_algorithm(const char *path) {
    if (!prepare_namespace(path)) return NULL;
    char cpp[PATH_MAX];
    if (strlen(path) >= sizeof(cpp)) return NULL;
    strcpy(cpp, path);
    char *slash = strrchr(cpp, '/');
    if (!slash || (size_t)(slash - cpp) + sizeof("/libc++_shared.so") > sizeof(cpp)) return NULL;
    strcpy(slash, "/libc++_shared.so");
    android_dlextinfo info = { .flags = ANDROID_DLEXT_USE_NAMESPACE, .library_namespace = algorithm_namespace };
    if (!android_dlopen_ext(cpp, RTLD_NOW | RTLD_LOCAL, &info)) {
        fprintf(stderr, "Monopan C++: %s\n", last_dlerror());
        return NULL;
    }
    return android_dlopen_ext(path, RTLD_NOW | RTLD_LOCAL, &info);
}
#else
/* Host-only protocol tests. This branch is absent from the Android binary. */
static void *load_algorithm(const char *path) { return dlopen(path, RTLD_NOW | RTLD_LOCAL); }
#endif

typedef void *(*MonopanInitFunction)(const void *parameters);
typedef int (*MonopanProcessFunction)(void *, const MonopanImage *, MonopanImage *);
typedef void (*MonopanDeinitFunction)(void **);

int main(int argc, char **argv) {
#ifndef MONOPAN_HOST_TEST
    if (argc == 3 && strcmp(argv[1], "--probe-namespaces") == 0) {
        return prepare_namespace(argv[2]) ? 0 : 6;
    }
#endif
    if (argc != 6) return 1;
    /* Preserve the original atoi parsing, dimensions and 64MP guard. */
    int width = atoi(argv[4]), height = atoi(argv[5]);
    if (width < 1 || width > 16384 || (width & 1) || height < 1 || height > 16384 || (height & 1)) return 2;
    size_t pixels = (size_t)width * (size_t)height;
    if (pixels > 64000000) return 2;
    size_t nv21_bytes = pixels * 3 / 2;
    unsigned char *input = malloc(nv21_bytes), *output = calloc(1, nv21_bytes);
    int result = 3;
    if (!input || !output) goto cleanup;
    FILE *file = fopen(argv[2], "rb");
    if (!file) { result = 4; goto cleanup; }
    size_t count = fread(input, 1, nv21_bytes, file);
    fclose(file);
    if (count != nv21_bytes) { result = 5; goto cleanup; }

    void *algorithm = load_algorithm(argv[1]);
    if (!algorithm) {
        fprintf(stderr, "Monopan: %s\n", last_dlerror());
        result = 6;
        goto cleanup;
    }
    MonopanInitFunction initialize = (MonopanInitFunction)dlsym(algorithm, "MonopanInit");
    MonopanProcessFunction process = (MonopanProcessFunction)dlsym(algorithm, "MonopanProcess");
    MonopanDeinitFunction deinitialize = (MonopanDeinitFunction)dlsym(algorithm, "MonopanDeinit");
    if (!initialize || !process || !deinitialize) { result = 7; goto cleanup; }
    _Alignas(8) unsigned char parameters[sizeof(monopan_init_parameters)];
    memcpy(parameters, monopan_init_parameters, sizeof(parameters));
    MonopanImage source, destination;
    monopan_image(&source, input, (unsigned)width, (unsigned)height);
    monopan_image(&destination, output, (unsigned)width, (unsigned)height);
    void *handle = initialize(parameters);
    if (!handle) { result = 8; goto cleanup; }
    int status = process(handle, &source, &destination);
    fprintf(stderr, "MonopanProcess result=%d\n", status);
    deinitialize(&handle);
    if (status != 0) { result = 9; goto cleanup; }

    /* Original runner writes only the monochrome Y plane: width * height bytes.
       The temporary destination descriptor still has both NV21 planes. */
    file = fopen(argv[3], "wb");
    if (!file) { result = 10; goto cleanup; }
    count = fwrite(output, 1, pixels, file);
    int close_status = fclose(file);
    result = count == pixels && close_status == 0 ? 0 : 11;
cleanup:
    free(input);
    free(output);
    return result;
}
