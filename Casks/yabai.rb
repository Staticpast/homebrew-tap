# `scripts/write-cask.sh` in Staticpast/yabai writes this file at each release.
cask "yabai" do
  version "8.2.0"
  sha256 "581fe53090b56160d975c0d5af506348e497fa2b949b39c3ca0eca1dd7256088"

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
