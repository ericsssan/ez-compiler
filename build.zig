const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const es_parser_mod = b.dependency("es_parser", .{
        .target = target,
        .optimize = .ReleaseFast,
    }).module("es-parser");

    const ez_checker_mod = b.dependency("ez_checker", .{
        .target = target,
        .optimize = .ReleaseFast,
    }).module("ez-checker");

    const mod = b.addModule("ez-compiler", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });
    mod.addImport("es_parser", es_parser_mod);
    mod.addImport("ez_checker", ez_checker_mod);

    const test_mod = b.createModule(.{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });
    test_mod.addImport("es_parser", es_parser_mod);
    test_mod.addImport("ez_checker", ez_checker_mod);
    const unit_tests = b.addTest(.{ .root_module = test_mod });
    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&b.addRunArtifact(unit_tests).step);
}
