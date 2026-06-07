const std = @import("std");

pub const Severity = enum { err, warning, suggestion, message };

pub const Diagnostic = struct {
    code: u32,
    severity: Severity,
    message: []const u8,
    /// Byte offset of the start of the offending range in the source.
    start: u32,
    /// Byte length of the offending range.
    length: u32,
};
