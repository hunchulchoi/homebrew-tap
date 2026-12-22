class LazyJanitor < Formula
  desc "TUI for tidying macOS Downloads, Trash, and installed apps"
  homepage "https://github.com/hunchulchoi/lazy-janitor"
  url "https://github.com/hunchulchoi/lazy-janitor/archive/a1e31c6191a8b4c66bb0840b0b298246f6ab9485.tar.gz"
  version "1.5.0"
  sha256 "f879786d37d4261daf1d244c4ef8b2c3304f60bee5c53b5ec914b2b679d9cf17"
  license "MIT"

  depends_on :macos
  depends_on "python@3.13"

  def install
    libexec.install "lazy_janitor.py"
    (bin/"lazy-janitor").write <<~EOS
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/lazy_janitor.py" "$@"
    EOS
    chmod 0755, bin/"lazy-janitor"
  end

  test do
    assert_match "Lazy Janitor", shell_output("#{bin}/lazy-janitor --help")
  end
end
