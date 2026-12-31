class Hdir < Formula
  desc "Mdir-style dual-panel TUI file manager"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.67.tar.gz"
  sha256 "24b707069d802a3f2b152167ae30313705eb2b50f93005cc082f0d32a78e2395"
  license "MIT"

  bottle do
    root_url "https://github.com/hunchulchoi/hdir/releases/download/v0.1.67"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "3b40f8d583df192ce164e1b17f40675d23bbfad687e522f7e4b058b7bc5f72ef"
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
