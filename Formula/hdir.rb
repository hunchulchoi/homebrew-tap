class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.66.tar.gz"
  sha256 "1f71790c14fc6c4fd0cef5e765a18f8c5296e78d270f872fd39f466ed2cf106a"
  license "MIT"

  bottle do
    root_url "https://github.com/hunchulchoi/hdir/releases/download/v0.1.66"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "496d5b6960d0805924d298b3a18e3815d4645612b9aa5417c69c8521ac35c6db"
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
