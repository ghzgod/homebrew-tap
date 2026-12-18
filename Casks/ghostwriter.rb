cask "ghostwriter" do
  version "2.0.0-beta.16"
  sha256 "39fb9f23fe62c0c52d2c583bbab9bf639fcac7fb6eddbd31457161c318f337fe"

  url "https://github.com/ghzgod/ghostwriter/releases/download/v#{version}/Ghostwriter_#{version}_universal.dmg"
  name "Ghostwriter"
  desc "Speech-to-text dictation that runs on your computer"
  homepage "https://github.com/ghzgod/ghostwriter"

  livecheck do
    url :url
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Ghostwriter.app"

  # The app is signed but not notarized, so Gatekeeper would refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Ghostwriter.app"]
  end

  zap trash: [
    "~/Library/Application Support/app.ghostwriter.desktop",
    "~/Library/Caches/app.ghostwriter.desktop",
    "~/Library/Logs/app.ghostwriter.desktop",
    "~/Library/Preferences/app.ghostwriter.desktop.plist",
    "~/Library/WebKit/app.ghostwriter.desktop",
  ]
end
