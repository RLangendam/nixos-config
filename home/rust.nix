{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    # Custom robust nightly toolchain with extensions and targets
    (rust-bin.selectLatestNightlyWith (
      toolchain:
      toolchain.default.override {
        extensions = [
          "rust-src"
          "rustfmt"
          "clippy"
          "miri"
          "rust-analyzer"
        ];
        targets = [
          "x86_64-unknown-linux-gnu"
          "wasm32-unknown-unknown"
        ];
      }
    ))

    cargo-binstall
    cargo-generate
    taplo
  ];
}
