class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://csharpx.org"
  version "0.37.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.37.0-beta.1/csharpx-sdk-0.37.0-beta.1-aarch64-apple-darwin.zip"
      sha256 "0bb235f2ae4714d3b4af2cb1e629efce0200cbb4a20ad0b668432c8221ba2acb"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.37.0-beta.1/csharpx-sdk-0.37.0-beta.1-x86_64-apple-darwin.zip"
      sha256 "6d3eff92c1a1902f9126a8e7d50c6f8242ef466617a3bc495059927dd678f4f5"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.37.0-beta.1/csharpx-sdk-0.37.0-beta.1-x86_64-unknown-linux-gnu.zip"
    sha256 "c17dfddcde6ac5330d2f1344bc6f8b5f3a135bc17c7339a9143cf1f0996621b2"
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
