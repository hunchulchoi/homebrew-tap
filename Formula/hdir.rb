class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.16.tar.gz"
  sha256 "ecb9e319312af9a8759a9540a2bcb83d24a7bd630fe0558110214231c16928e2"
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
