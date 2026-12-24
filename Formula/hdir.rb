class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.18.tar.gz"
  sha256 "6ef4e308aa359960910af169bead31b1b3336b753ccee310fe10642d99bc8d8a"
  license "MIT"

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
