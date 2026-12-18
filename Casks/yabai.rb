# `scripts/write-cask.sh` in Staticpast/yabai writes this file at each release.
cask "yabai" do
  version "8.3.1"
  sha256 "1508ff055732738c97a1dd8b31d2cfd08a7668e111f315f997a74e37b7abdd7f"

  url "https://github.com/Staticpast/yabai/releases/download/v#{version}/yabai-staticpast.zip"
  name "Yabai by Staticpast"
  desc "Tiling window manager, unofficial Staticpast build"
  homepage "https://github.com/Staticpast/yabai"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "yabai.app"
  binary "#{appdir}/yabai.app/Contents/MacOS/yabai"
  manpage "#{appdir}/yabai.app/Contents/Resources/yabai.1"

  caveats <<~EOS
    Start Yabai now and at each login:
      yabai --start-service

    Then allow Yabai by Staticpast in System Settings > Privacy & Security > Accessibility.

    After an upgrade, start the new version:
      yabai --restart-service

    Before you uninstall, remove the service:
      yabai --stop-service
      yabai --uninstall-service
  EOS
end
