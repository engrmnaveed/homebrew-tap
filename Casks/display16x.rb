cask "display16x" do
  version "0.5.5"
  sha256 "d611445c857297825b73adcad6df960fa0f818d5aa2dd52965548feec84f0d44"

  url "https://github.com/engrmnaveed/macdisplay-16x/releases/download/v#{version}/display16x-#{version}-macos-arm64.zip"
  name "Display 16X"
  desc "Menu bar controls for display resolution, brightness and volume"
  homepage "https://github.com/engrmnaveed/macdisplay-16x"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Display 16X.app"
  binary "#{appdir}/Display 16X.app/Contents/MacOS/display16x"

  uninstall quit: "com.16xbrains.macdisplay16x"

  zap trash: "~/Library/Application Support/com.16xbrains.macdisplay16x"
end
