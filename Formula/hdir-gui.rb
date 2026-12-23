class HdirGui < Formula
  desc "Mdir-style dual-panel file manager in a window of its own"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.10.tar.gz"
  sha256 "82f067a6ba06639d7a506d95b34cafe4df74c474ffded282e049d26651f8e35f"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", "--bin", "hdir-gui", *std_cargo_args(features: "gui")
  end

  test do
    assert_equal "hdir #{version}", shell_output("#{bin}/hdir-gui --version").strip
  end
end
