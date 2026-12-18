cask "diskuse16x" do
  version "1.0.1"
  sha256 "e437d3f90dae193f84a5d699a6c934709b6f83e1b20ffe3995664703a9b2dd68"

  url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-#{version}-macos-universal.zip"
  name "DiskUse16x"
  desc "Read-only disk space analyzer"
  homepage "https://github.com/engrmnaveed/diskuse16x"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "DiskUse16x.app"

  zap trash: [
    "~/Library/Preferences/com.16xbrains.diskuse16x.plist",
    "~/Library/Preferences/com.16xbrains.space16x.plist",
    "~/Library/Saved Application State/com.16xbrains.diskuse16x.savedState",
    "~/Library/Saved Application State/com.16xbrains.space16x.savedState",
  ]
end
