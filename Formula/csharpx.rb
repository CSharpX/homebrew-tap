class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://csharpx.org"
  version "0.35.1-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.35.1-beta.1/csharpx-sdk-0.35.1-beta.1-aarch64-apple-darwin.zip"
      sha256 "520b5e5832b3cc7073b0b0b7e5d6dc6eee430d1b49518d4a3c47983e5f3aa54d"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.35.1-beta.1/csharpx-sdk-0.35.1-beta.1-x86_64-apple-darwin.zip"
      sha256 "821f74572075cc8fd8a7639687e389231f65d51a1082f6323c41bee918362df4"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.35.1-beta.1/csharpx-sdk-0.35.1-beta.1-x86_64-unknown-linux-gnu.zip"
    sha256 "bc0a3a2f3774b55d3a5b84c1aa695d2c7a1aaec46af3ffd88c4bb38a693bec33"
    depends_on arch: :x86_64
    depends_on "llvm"
  end

  def install
    libexec.install Dir["*"]
    if OS.linux?
      llvm = Formula["llvm"].opt_bin
      (bin/"csxx").write_env_script libexec/"bin/csxx", PATH: "#{llvm}:$PATH"
    else
      bin.install_symlink libexec/"bin/csxx"
    end
  end

  test do
    assert_equal "csxx #{version}", shell_output("#{bin}/csxx --version").strip
    system bin/"csxx", "new", "console", "-o", "HelloWorld"
    assert_equal "Hello, World!", shell_output("#{bin}/csxx run HelloWorld").strip
  end
end
