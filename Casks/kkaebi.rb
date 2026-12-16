cask "kkaebi" do
  version "0.138.0"
  sha256 "1fbce3420af9c366716f739c748a65ded46b147bf0ba94a20c665fe81aa42eec"

  url "https://github.com/dj258255/kkaebi/releases/download/v#{version}/Kkaebi-#{version}.dmg"
  name "Kkaebi"
  name "깨비"
  desc "Terminal emulator that reads Ghostty config and handles Korean input"
  homepage "https://github.com/dj258255/kkaebi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Kkaebi.app"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/kkaebi"
  binary "#{appdir}/Kkaebi.app/Contents/MacOS/btctl"

  zap trash: [
    "~/.config/kkaebi",
    "~/Library/Application Support/kkaebi",
    "~/Library/Caches/com.dj258255.kkaebi",
    "~/Library/HTTPStorages/com.dj258255.kkaebi",
    "~/Library/Preferences/com.dj258255.kkaebi.plist",
    "~/Library/Saved Application State/com.dj258255.kkaebi.savedState",
  ]
end
