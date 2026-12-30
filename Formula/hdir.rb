class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.63.tar.gz"
  sha256 "463e33c50545ba21378b9ab5f17e0729424908ef38adfa5691defbe7ccf0c661"
  license "MIT"

  bottle do
    root_url "https://github.com/hunchulchoi/hdir/releases/download/v0.1.63"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "610377002cca90d2c9b41a57438479ddf2b4db5baf9e971d0c7dd909fca3d207"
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
