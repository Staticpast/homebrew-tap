# `scripts/update-tap.sh` in Staticpast/yabai writes the url and sha256 lines at each release.
class Yabai < Formula
  desc "Tiling window manager, unofficial Staticpast build for macOS 27"
  homepage "https://github.com/Staticpast/yabai"
  url "https://github.com/Staticpast/yabai/releases/download/v8.1.0/yabai-staticpast.tar.gz"
  sha256 "6c50246ca6522c1e7bff7a5e8a8ce0deb96d4786089c1ae7dfcf1777b489de04"
  license "MIT"

  depends_on macos: :golden_gate

  def install
    bin.install "yabai"
    man1.install "yabai.1"
  end

  def caveats
    <<~EOS
      Start yabai now and at each login:
        yabai --start-service

      Allow yabai in System Settings > Privacy & Security > Accessibility.
      Then start it again:
        yabai --restart-service

      macOS asks for this permission again after each upgrade.
    EOS
  end

  test do
    assert_match "yabai-v#{version}", shell_output("#{bin}/yabai --version")
  end
end
