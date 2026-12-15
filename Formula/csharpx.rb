class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://github.com/CSharpX/csharpx-lang"
  version "0.19.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.19.0-alpha.1/csharpx-sdk-0.19.0-alpha.1-aarch64-apple-darwin.zip"
      sha256 "f2c1f6b58d23d578d344ad28c051dc692a9c67bac905c3fbe5e140480343a4c8"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.19.0-alpha.1/csharpx-sdk-0.19.0-alpha.1-x86_64-apple-darwin.zip"
      sha256 "7363d54351ba61bb1c5d6ad6efeabf3b493e03972e71a181160a9ba4432855d6"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.19.0-alpha.1/csharpx-sdk-0.19.0-alpha.1-x86_64-unknown-linux-gnu.zip"
    sha256 "373e2cfebe8de6e2bf6e931350a5c714cf6d7221edf8d60b06b77725f73556e2"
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
    system bin/"csxx", "new", "HelloWorld"
    assert_equal "Hello, CSharpX!", shell_output("#{bin}/csxx run HelloWorld").strip
  end
end
