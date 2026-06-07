//! ez-compiler — TypeScript compiler built on es-parser and ez-checker.
//!
//! Pipeline:
//!   source → [es-parser] → AST + SemanticResult
//!          → [ez-checker] → typed AST
//!          → [ez-compiler] → JS + .d.ts + source maps + diagnostics

pub const compiler = @import("compiler.zig");
pub const diagnostic = @import("diagnostic.zig");
pub const emitter = @import("emitter.zig");
