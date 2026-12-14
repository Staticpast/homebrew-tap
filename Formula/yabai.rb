# `scripts/update-tap.sh` in Staticpast/yabai writes the url and sha256 lines at each release.
class Yabai < Formula
  desc "Tiling window manager, unofficial Staticpast build for macOS 27"
  homepage "https://github.com/Staticpast/yabai"
  url "https://github.com/Staticpast/yabai/releases/download/v8.0.2/yabai-staticpast.tar.gz"
  sha256 "0db354ea29d766a0cc3811ff963b8c92fd04b3cb13f0715c8555fad7b1c4ccea"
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
