class LazyJanitor < Formula
  desc "TUI for tidying macOS Downloads, Trash, and installed apps"
  homepage "https://github.com/hunchulchoi/lazy-janitor"
  url "https://github.com/hunchulchoi/lazy-janitor/archive/192c28bc8c9e2c74a60845431742c7d4740a608e.tar.gz"
  version "1.30.0"
  sha256 "4e5e73ecc95e615063d1e7c45c18a636c2b8b7887db8247d538e71c2ab4feeb8"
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
