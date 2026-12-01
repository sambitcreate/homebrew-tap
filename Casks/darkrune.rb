cask "darkrune" do
  version "0.4.0"
  sha256 "ed1b51d4459ff786448e6560e9536b322fbc9073407229ba78760bba268c17b8"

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
