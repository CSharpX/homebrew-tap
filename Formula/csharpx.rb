class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://github.com/CSharpX/csharpx-lang"
  version "0.29.1-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.29.1-alpha.1/csharpx-sdk-0.29.1-alpha.1-aarch64-apple-darwin.zip"
      sha256 "7c912bea92a45a548546ca81ef9c525c04ec2492ca3961e969180ad80ae50879"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.29.1-alpha.1/csharpx-sdk-0.29.1-alpha.1-x86_64-apple-darwin.zip"
      sha256 "65b77fd8f5eaea7543f2886447ecf9afb1310655715aaa2df4da87e248a0dd8d"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.29.1-alpha.1/csharpx-sdk-0.29.1-alpha.1-x86_64-unknown-linux-gnu.zip"
    sha256 "bfedc76c31864895d8c3d22dbf8f75179f7e74f1e729189bf5cbf34a192a66fe"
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
