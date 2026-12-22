class LazyJanitor < Formula
  desc "TUI for tidying macOS Downloads, Trash, and installed apps"
  homepage "https://github.com/hunchulchoi/lazy-janitor"
  url "https://github.com/hunchulchoi/lazy-janitor/archive/1959e51fb812a32e93a0abdf715c646e5011b34a.tar.gz"
  version "1.11.0"
  sha256 "52fa3abce43135037ef3188b3b63582473b0bf3ed298fcd22683b11d84d1799c"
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
