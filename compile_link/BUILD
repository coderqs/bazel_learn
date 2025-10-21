load("//compile_link:compile.bzl", "compile")
load("//compile_link:link.bzl", "link")

compile(
    name = "compile",
    srcs = [
        "src/main.cpp",
        "src/my_func.cpp",
    ],
    hdrs = [
        "src/my_func.h"
    ],
)

link(
    name = "link",
    objs = [
        ":compile",
    ],
    out = "main"       
)
