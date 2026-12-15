# CSharpX Homebrew tap

Install the [CSharpX](https://github.com/CSharpX/csharpx-lang) preview SDK from its [GitHub release](https://github.com/CSharpX/csharpx-lang/releases/tag/v0.19.0-alpha.1). The formula selects the native SDK for your host and verifies its SHA-256 digest.

```sh
brew install csharpx/tap/csharpx
csxx new HelloWorld
csxx run HelloWorld
```

The last command prints `Hello, CSharpX!`. To use the short command, run `brew tap csharpx/tap` once, then `brew install csharpx`.

## Requirements

- macOS on Apple Silicon or Intel with Xcode Command Line Tools and Clang 15 or newer.
- Linux x86-64 with a compatible glibc and C development environment. The Ubuntu 24.04 SDK uses Homebrew LLVM. Install `libcurl4-openssl-dev` for HTTP and `libsqlite3-dev` for SQLite applications.

Run `csxx doctor` to check native linking. To explore the bundled projects, copy the contents of `$(brew --prefix csharpx)/libexec/examples` to a writable directory.

```sh
brew test csharpx/tap/csharpx
brew upgrade csharpx/tap/csharpx
brew uninstall csharpx/tap/csharpx
```

[Website](https://csharpx.github.io/csharpx-lang/) · [Installation guide](https://github.com/CSharpX/csharpx-lang/blob/main/docs/install.md) · [Report issues](https://github.com/CSharpX/csharpx-lang/issues) · [License](LICENSE)
