def _link_implementation(ctx):
    output = []
    
    for f in ctx.files.srcs:
        out = ctx.actions.declare_file(
            "{}.o".format(f.path[:-4]))
        print("compiling {} -> {}".format(f, out))
        
        inputs = [f]
        inputs = extend(ctx.files.hdrs)
        
        args = ctx.actions.args()
        args.add(f)
        args.add("-o")
        args.add(out)
        
        args.add("-c")
        
        ctx.actions.run(
            executable = "/usr/bin/g++",
            arguments = [args],
            inputs = inputs,
            outputs = [out]
        )
        
        return [DefautInfo(files = depset(output))]
        
        

compile = rule(
    implementation = _compile_implementation,
    attrs = {
        "srcs": attr.label_list(
            allow_files = True,
            doc = "input source files",
        ),
        "hdrs": attr.label_list(
            allow_file = True,
            doc = "input header files",
        )
    },
    executable = False,
    test = False,
)