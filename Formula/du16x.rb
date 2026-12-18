class Du16x < Formula
  desc "Disk space explorer for the terminal"
  homepage "https://github.com/engrmnaveed/diskuse16x"
  version "1.0.1"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-aarch64-apple-darwin.tar.gz"
      sha256 "d80434526da1eca5e290242918248690497a2e2969f0df208c4d4db98c152a1f"
    end
    on_intel do
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-x86_64-apple-darwin.tar.gz"
      sha256 "017d94e85b7c9b474bf1e8c6993446bcd39fafc85391b303c613be2365541b44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8800001f1b171598149f7cfebed838cb8e71125ad80d2e7f0a4bc85f2d9aea27"
    end
    on_intel do
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d0cf564a734f72700da972351da1aeb8cf4f6102855865ef36f69dc27ed24a0"
    end
  end

  conflicts_with "du16x-pro", because: "both install the `diskuse16x` and `du16x` commands"

  def install
    bin.install "diskuse16x"
    bin.install_symlink "diskuse16x" => "du16x"
    doc.install Dir["*.md"], "example-report.json"
  end

  test do
    assert_equal "diskuse16x #{version}", shell_output("#{bin}/diskuse16x --version").strip
    assert_equal "diskuse16x #{version}", shell_output("#{bin}/du16x --version").strip
    (testpath/"folder/file").write "DiskUse16x"
    report = JSON.parse(shell_output("#{bin}/diskuse16x scan #{testpath}/folder --json"))
    assert_equal "basic", report["edition"]
  end
end
