class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.38.tar.gz"
  sha256 "5e504010b3d76457aa523db1a06f7b4f00dbcfe06419993a6f5112694ff6f2e2"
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
