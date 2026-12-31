class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.70.tar.gz"
  sha256 "0f485c01299560abc3306800ce7563b8d2b1bfafc724c8f4598d3e44c636f5f3"
  license "MIT"

  bottle do
    root_url "https://github.com/hunchulchoi/hdir/releases/download/v0.1.70"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "28ac03607496ca0be9beb9b81c27d67804fafc141a355673d9de30ea6c3b58b7"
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
