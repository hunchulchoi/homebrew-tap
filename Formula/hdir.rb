class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.71.tar.gz"
  sha256 "d135cd1915bcd6290a53d7ecc2dcc4be614833cf5025da210adcd44cdef4e6ee"
  license "MIT"

  bottle do
    root_url "https://github.com/hunchulchoi/hdir/releases/download/v0.1.71"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "cfde0899615ac8df63e64142f1649b20d2fa31d99fa3d157d073821ebd20c3c2"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    pkgshare.install "shell"
  end

  def caveats
    <<~EOS
      The `h` command starts hdir and, when you quit, goes to the folder you
      were in. To use it, add this to ~/.zshrc (or hdir.bash to ~/.bashrc):
        source #{opt_pkgshare}/shell/hdir.zsh
    EOS
  end

  test do
    assert_equal "hdir #{version}", shell_output("#{bin}/hdir --version").strip
  end
end
