cc_binary(
    name = "cpp-init",
    srcs = ["src/main.cpp"],
    deps = [
        "@ext_cli11//:cli11",
        "@ext_fmt//:fmt",
    ],
    copts = ["-std=c++20", "-Wall", "-Wextra", "-Wpedantic"],
)
