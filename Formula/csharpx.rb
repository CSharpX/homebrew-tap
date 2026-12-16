class Csharpx < Formula
  desc "Native compiler and SDK for the CSharpX language"
  homepage "https://github.com/CSharpX/csharpx-lang"
  version "0.28.0-alpha.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.28.0-alpha.1/csharpx-sdk-0.28.0-alpha.1-aarch64-apple-darwin.zip"
      sha256 "8ac420d9bb693357f018c03df67012c100ea293eb4f78d7592abb738efbd7713"
    end
    on_intel do
      url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.28.0-alpha.1/csharpx-sdk-0.28.0-alpha.1-x86_64-apple-darwin.zip"
      sha256 "5db535bba3945bd5403b799c30c0e706b6fbf434aaa6aba5c2367d4ff462b5dc"
    end
  end

  on_linux do
    url "https://github.com/CSharpX/csharpx-lang/releases/download/v0.28.0-alpha.1/csharpx-sdk-0.28.0-alpha.1-x86_64-unknown-linux-gnu.zip"
    sha256 "b63cb64f18c97c64acbb07724f2e81c085d39a4ce750e7a05397f712a900ede7"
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
