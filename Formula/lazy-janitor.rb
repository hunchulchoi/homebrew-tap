class LazyJanitor < Formula
  desc "TUI for tidying macOS Downloads, Trash, and installed apps"
  homepage "https://github.com/hunchulchoi/lazy-janitor"
  url "https://github.com/hunchulchoi/lazy-janitor/archive/ef3363195b927bd0a3bd6450bbc12f2b4c58e616.tar.gz"
  version "1.31.1"
  sha256 "4ebdd36d4506247a65c0de5ac98136c99ce4110cc7a823810b6a7d7dcb21e8e5"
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
