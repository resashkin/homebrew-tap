cask "studio-display-helper" do
  version "1.0.1"
  sha256 "dcac6fe832d44cb6480bd62b6a7389e37004b59aed407538a45e0b4f3c0efba1"

  url "https://github.com/resashkin/studio-display-helper/releases/download/v#{version}/StudioDisplayHelper-#{version}.zip"
  name "Studio Display Helper"
  desc "Menu bar helper for MacBook + Apple Studio Display: bass cut, built-in screen off"
  homepage "https://github.com/resashkin/studio-display-helper"

  depends_on macos: ">= :sonoma"

  app "StudioDisplayHelper.app"

  # The app is not notarized; drop the quarantine flag so it opens without the Gatekeeper prompt.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/StudioDisplayHelper.app"]
  end

  uninstall quit: "io.github.resashkin.StudioDisplayHelper"

  zap trash: [
    "~/Library/Preferences/io.github.resashkin.StudioDisplayHelper.plist",
    "~/Library/Logs/studio_display_helper.log",
  ]
end
