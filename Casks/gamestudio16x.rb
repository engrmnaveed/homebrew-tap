cask "gamestudio16x" do
  version "0.2.0-beta.1"
  sha256 "90155922060b7ce2546a0f7c7e6a10568742c1408918bfc6e7a7f069b16f6f8b"

  url "https://github.com/engrmnaveed/GameStudio16x/releases/download/v#{version}/gamestudio16x-#{version}-macos-universal.dmg"
  name "GameStudio16x"
  desc "See a game run, steer a coding agent and review what changed"
  homepage "https://github.com/engrmnaveed/GameStudio16x"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "GameStudio16x.app"

  uninstall quit: "com.16xbrains.gamestudio16x"

  zap trash: [
    "~/Library/Application Support/com.16xbrains.gamestudio16x",
    "~/Library/Caches/com.16xbrains.gamestudio16x",
    "~/Library/WebKit/com.16xbrains.gamestudio16x",
  ]

  caveats <<~EOS
    GameStudio16x #{version} is a pre-release, to try the studio.

    The studio does nothing without its engine, a separate download on the
    release's page:
      https://github.com/engrmnaveed/GameStudio16x/releases/tag/v#{version}
    Unpack it, then on the studio's Home click "Choose the engine's program"
    and pick the rwgpu program inside it.

    GameStudio16x is ad hoc signed and not notarized by Apple, so macOS blocks
    the first launch. To allow it once:
      1. Open GameStudio16x and click Done in the warning.
         Don't click Move to Trash, which deletes the app.
      2. Open System Settings > Privacy & Security.
      3. Under Security, click Open Anyway next to the GameStudio16x message.
      4. Enter your password or use Touch ID, then click Open Anyway.

    Open Anyway appears only after a launch attempt, for about an hour.

    Or remove the quarantine attribute yourself:
      xattr -dr com.apple.quarantine "#{appdir}/GameStudio16x.app"
  EOS
end
