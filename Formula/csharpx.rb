class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://csharpx.org"
  version "0.35.0-beta.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.35.0-beta.1/csharpx-sdk-0.35.0-beta.1-aarch64-apple-darwin.zip"
      sha256 "1acfe3596f236d74b8eee8c02904523ac1fa37d6b8b3d764d1a51fabef42a953"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.35.0-beta.1/csharpx-sdk-0.35.0-beta.1-x86_64-apple-darwin.zip"
      sha256 "b3d27c67f22927ffe42a987aced34114cd410c11fef085b1177af4ea8a4a116f"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.35.0-beta.1/csharpx-sdk-0.35.0-beta.1-x86_64-unknown-linux-gnu.zip"
    sha256 "25b86251019387a6b5c11db04b3c262df4a69a25a8e74f8f0c76783a9a78e222"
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
