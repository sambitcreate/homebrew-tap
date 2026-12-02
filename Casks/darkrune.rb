cask "darkrune" do
  version "0.5.0"
  sha256 "69ea2b021de6fd15df445be8456f3fb434a49cc785a93b7bf5f52301c37c1d06"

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
