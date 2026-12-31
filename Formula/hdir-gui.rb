class HdirGui < Formula
  desc "Mdir-style dual-panel file manager in a window of its own"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.67.tar.gz"
  sha256 "24b707069d802a3f2b152167ae30313705eb2b50f93005cc082f0d32a78e2395"
  license all_of: ["MIT", "OFL-1.1"] # the program, and the font inside it

  bottle do
    root_url "https://github.com/hunchulchoi/hdir/releases/download/v0.1.67"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "8b7b05babc3283cbf0b7fc012b31294fa88938a1b33bc5984930f05faf4fbfec"
  end

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", "--bin", "hdir-gui", *std_cargo_args(features: "gui")
    # (a copy: `install` would move it away from the script below, which needs it too)
    pkgshare.mkpath
    cp "assets/fonts/OFL.txt", pkgshare/"D2Coding-OFL.txt"
    # The program is installed first: an app that cannot be built must not fail the install.
    return if quiet_system "scripts/build-app.sh", bin/"hdir-gui", prefix

    opoo "hdir.app could not be built. The program itself is installed: run `hdir-gui` in a terminal."
  end

  def caveats
    <<~EOS
      hdir.app is in #{opt_prefix}. Nothing was written to /Applications.

      Link it (recommended, stays right after upgrades):
        mkdir -p ~/Applications
        ln -sf "#{opt_prefix}/hdir.app" ~/Applications/

      Or copy it. A copy is NOT updated by brew upgrade, so repeat after each one:
        mkdir -p ~/Applications
        rm -rf ~/Applications/hdir.app
        cp -R "#{opt_prefix}/hdir.app" ~/Applications/

      If a copied hdir.app is already there, remove it before linking.
    EOS
  end

  test do
    assert_equal "hdir #{version}", shell_output("#{bin}/hdir-gui --version").strip
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"hdir.app" if (prefix/"hdir.app").exist?
  end
end
