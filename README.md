# ez-compiler

A TypeScript compiler built on [es-parser](https://github.com/ericsssan/es-parser) and [ez-checker](https://github.com/ericsssan/ez-checker).

```
es-parser    — lex, parse, bind
ez-checker   — type inference
ez-compiler  — emit JS, .d.ts, source maps, diagnostics
```

## Pipeline

```
source
  → es-parser  → AST + SemanticResult
  → ez-checker → typed AST
  → ez-compiler → JS output
                → .d.ts declarations
                → source maps
                → diagnostics
```

## Status

Early. The parser and type checker are complete. The emitter is under development.

See [open issues](https://github.com/ericsssan/ez-compiler/issues) for what's being built.

## Usage

`build.zig.zon`:
```zig
.dependencies = .{
    .ez_compiler = .{ .path = "../ez-compiler" },
},
```

`build.zig`:
```zig
const ez_compiler_mod = b.dependency("ez_compiler", .{
    .target = target,
    .optimize = .ReleaseFast,
}).module("ez-compiler");

your_module.addImport("ez_compiler", ez_compiler_mod);
```
