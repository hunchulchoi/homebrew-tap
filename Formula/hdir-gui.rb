class HdirGui < Formula
  desc "Mdir-style dual-panel file manager in a window of its own"
  homepage "https://github.com/hunchulchoi/hdir"
  url "https://github.com/hunchulchoi/hdir/archive/refs/tags/v0.1.69.tar.gz"
  sha256 "e0deb3f88c32635895094e45d2997d5c59e593c1eb21bd48915e8ba88bef9682"
  license all_of: ["MIT", "OFL-1.1"] # the program, and the font inside it

  bottle do
    root_url "https://github.com/hunchulchoi/hdir/releases/download/v0.1.69"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "01f83807a19e7a7ae9481d8f8e7af0a306676b113c2f9ea1bc57df137dd5e57f"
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
