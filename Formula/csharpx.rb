class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://csharpx.org"
  version "0.36.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.36.0-beta.1/csharpx-sdk-0.36.0-beta.1-aarch64-apple-darwin.zip"
      sha256 "66fb6f7bec57336f1834113bda66aa50b38aa4804e3ef80fe368c07cd53d9372"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.36.0-beta.1/csharpx-sdk-0.36.0-beta.1-x86_64-apple-darwin.zip"
      sha256 "e3dfd29c6c170e707fddd80dbd18f50df1d75564941998b1b05782556084a742"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.36.0-beta.1/csharpx-sdk-0.36.0-beta.1-x86_64-unknown-linux-gnu.zip"
    sha256 "0737ac5fe0553c7362601fcfd235a2ef24ed362e17670793fc37138dfb072753"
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
