cask "kkaebi" do
  version "0.140.0"
  sha256 "019414db0b2c59aab10674e31457b45f4c5a12f722de2d933ed9f6c7e1912e4e"

  url "https://github.com/dj258255/kkaebi/releases/download/v#{version}/Kkaebi-#{version}.dmg"
  name "Kkaebi"
  name "깨비"
  desc "Terminal emulator with reliable Korean input"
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
  binary "#{appdir}/Kkaebi.app/Contents/Resources/kkaebi-setup"

  zap trash: [
    "~/.config/kkaebi",
    "~/Library/Application Support/kkaebi",
    "~/Library/Caches/com.dj258255.kkaebi",
    "~/Library/HTTPStorages/com.dj258255.kkaebi",
    "~/Library/Preferences/com.dj258255.kkaebi.plist",
    "~/Library/Saved Application State/com.dj258255.kkaebi.savedState",
  ]
end
