# Written by scripts/render-homebrew-formula.py for each release. Edit the
# template in packaging/homebrew/aura.rb.in of johnolafenwa/Aura, not this file.
class Aura < Formula
  desc "Compiler and tools for the Aura programming language"
  homepage "https://johnolafenwa.github.io/Aura/"
  version "0.19.0-preview"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/johnolafenwa/Aura/releases/download/v0.19.0-preview/aura-v0.19.0-preview-aarch64-apple-darwin.tar.gz"
      sha256 "716c392cb8abba45e8c57508b8199cad25c3ed9949092fcf95fc4a9d71b10ff1"
    end
    on_intel do
      url "https://github.com/johnolafenwa/Aura/releases/download/v0.19.0-preview/aura-v0.19.0-preview-x86_64-apple-darwin.tar.gz"
      sha256 "23378edfa6a3ba011c596357a442e47c19b738d677ced62daf7c37809b19b86c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johnolafenwa/Aura/releases/download/v0.19.0-preview/aura-v0.19.0-preview-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bccc67243be9ac528aada6170c3eb573047fc957e04c74cb255bdfcb758d34b8"
    end
    on_intel do
      url "https://github.com/johnolafenwa/Aura/releases/download/v0.19.0-preview/aura-v0.19.0-preview-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12cd7f537fd2d8a41e7876455eda622141f0c00df20023a49c0bd01a3aea8602"
    end
  end

  def install
    bin.install "bin/aura"
    bin.install "bin/solver"
    # `aura` looks for its runtime in ../lib/aura beside its own directory.
    (lib/"aura").install Dir["lib/aura/*"]
    # Tells `aura upgrade` that Homebrew owns these files.
    (lib/"aura/install-manager").write "homebrew\n"
    pkgshare.install "examples"
    doc.install "README.md", "AURA_CLI_README.md"
  end

  def caveats
    text = "`aura build` and native `aura run` link programs with the system C compiler.\n"
    on_macos do
      text += "Install the Xcode command-line tools for it:\n  xcode-select --install\n"
    end
    on_linux do
      text += "On Debian or Ubuntu, install it with:\n  sudo apt-get install build-essential\n"
    end
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aura --version")
    example = pkgshare/"examples/basic_addition.au"
    assert_equal "16\n", shell_output("#{bin}/aura run --backend mir #{example}")
    assert_match "brew upgrade aura", shell_output("#{bin}/aura upgrade 2>&1", 1)
  end
end
