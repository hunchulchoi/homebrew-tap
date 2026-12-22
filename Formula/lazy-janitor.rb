class LazyJanitor < Formula
  desc "TUI for tidying macOS Downloads, Trash, and installed apps"
  homepage "https://github.com/hunchulchoi/lazy-janitor"
  url "https://github.com/hunchulchoi/lazy-janitor/archive/4d863fb987d0d6be9296236e875b828d0bb8df71.tar.gz"
  version "1.27.0"
  sha256 "b6259684d591f39656e78886c9a33030b8204669f80835ebb667cd581cb2c2f2"
  license "MIT"

  depends_on :macos
  depends_on "python@3.13"

  def install
    libexec.install "lazy_janitor.py"
    (bin/"lazy-janitor").write <<~EOS
      #!/bin/sh
      case "$LANG" in *UTF-8*|*utf8*) ;; *) export LANG=en_US.UTF-8 ;; esac
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/lazy_janitor.py" "$@"
    EOS
    chmod 0755, bin/"lazy-janitor"
  end

  test do
    assert_match "Lazy Janitor", shell_output("#{bin}/lazy-janitor --help")
  end
end
