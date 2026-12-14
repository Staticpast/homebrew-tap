# `scripts/update-tap.sh` in Staticpast/yabai writes the url and sha256 lines at each release.
class Yabai < Formula
  desc "Tiling window manager, unofficial Staticpast build for macOS 27"
  homepage "https://github.com/Staticpast/yabai"
  url "https://github.com/Staticpast/yabai/releases/download/v8.0.1/yabai-staticpast.tar.gz"
  sha256 "ad93098ea0881eab1141c106f36c1e8b66eaa9bae8af8cd20a606972a1e8c2c2"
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
