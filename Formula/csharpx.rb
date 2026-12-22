class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://csharpx.org"
  version "0.34.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.34.0-alpha.1/csharpx-sdk-0.34.0-alpha.1-aarch64-apple-darwin.zip"
      sha256 "3792f791062779e6b019fb45f96439bcb87352731f4fcc3b0c05274d59a242ad"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.34.0-alpha.1/csharpx-sdk-0.34.0-alpha.1-x86_64-apple-darwin.zip"
      sha256 "f4ed77b394bf64114de402ba5cc2b076e9f59fe6092b4aebb5c341f20ecca3ce"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.34.0-alpha.1/csharpx-sdk-0.34.0-alpha.1-x86_64-unknown-linux-gnu.zip"
    sha256 "cdcd660942e67158c242cd8fc0efb2ee60efcdc0843f1d362f3c19128a3e26ef"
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
