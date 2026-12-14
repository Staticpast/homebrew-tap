# `scripts/update-tap.sh` in Staticpast/yabai writes the url and sha256 lines at each release.
class Yabai < Formula
  desc "Tiling window manager, unofficial Staticpast build for macOS 27"
  homepage "https://github.com/Staticpast/yabai"
  url "https://github.com/Staticpast/yabai/releases/download/v8.0.0/yabai-staticpast.tar.gz"
  sha256 "31bc07d27646525eb4ac0bee81db082f94d50de1fc7891a5c0cc776b925e05d2"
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
