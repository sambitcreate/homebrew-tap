cask "darkrune" do
  version "0.5.1"
  sha256 "f44844c641771d120a771fd20efce5fbf9eab25b05fd5945571956ffc9f9792f"

  url "https://github.com/sambitcreate/darkrune/releases/download/v#{version}/Darkrune-v#{version}-macos-arm64.dmg"
  name "Darkrune"
  desc "GPU-accelerated RAW photo editor"
  homepage "https://github.com/sambitcreate/darkrune"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Darkrune.app"
  binary "#{appdir}/Darkrune.app/Contents/MacOS/dr"

  zap trash: [
    "~/.config/darkrune",
    "~/Library/Caches/com.sambitcreate.darkrune",
    "~/Library/HTTPStorages/com.sambitcreate.darkrune",
    "~/Library/Preferences/com.sambitcreate.darkrune.plist",
    "~/Library/Saved Application State/com.sambitcreate.darkrune.savedState",
  ]
end
