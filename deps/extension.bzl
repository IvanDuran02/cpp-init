load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

def _ext_impl(mctx):
    http_archive(
        name = "ext_fmt",
        urls = ["https://github.com/fmtlib/fmt/archive/refs/tags/11.0.2.tar.gz"],
        strip_prefix = "fmt-11.0.2",
        build_file_content = """
cc_library(
    name = "fmt",
    hdrs = glob(["include/**/*.h"]),
    includes = ["include"],
    defines = ["FMT_HEADER_ONLY=1"],  # <-- export to dependents
    visibility = ["//visibility:public"],
)
""",
    )

    http_archive(
        name = "ext_cli11",
        urls = ["https://github.com/CLIUtils/CLI11/archive/refs/tags/v2.4.2.tar.gz"],
        strip_prefix = "CLI11-2.4.2",
        build_file_content = """
cc_library(
    name = "cli11",
    hdrs = glob(["include/**"]),
    includes = ["include"],
    visibility = ["//visibility:public"],
)
""",
    )

ext = module_extension(implementation = _ext_impl)

