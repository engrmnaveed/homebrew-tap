class Du16xPro < Formula
  desc "Disk space explorer for the terminal, Pro edition"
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
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-pro-aarch64-apple-darwin.tar.gz"
      sha256 "2f702897b4e0a60ba8d996f5c2cbcacace6d1c7237b47f571fdd6120bfac778d"
    end
    on_intel do
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-pro-x86_64-apple-darwin.tar.gz"
      sha256 "5f54905719f40b0ab1bbfc4b2007c22abf4caf6cecfa7f73c72dcdc9a320cb93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-pro-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e283e5384eb4bafd7c7e3701f40b76f50588f0c5ae096ed2ce0373e1c6ec0111"
    end
    on_intel do
      url "https://github.com/engrmnaveed/diskuse16x/releases/download/v#{version}/diskuse16x-pro-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9e15b2122cea1fbf4f4f9a1fdab59aa40d492a0b266161f262ebab76b760c0d"
    end
  end

  conflicts_with "du16x", because: "both install the `diskuse16x` and `du16x` commands"

  def install
    bin.install "diskuse16x"
    bin.install_symlink "diskuse16x" => "du16x"
    doc.install Dir["*.md"], "example-report.json"
  end

  test do
    assert_equal "diskuse16x #{version} (pro)", shell_output("#{bin}/diskuse16x --version").strip
    assert_equal "diskuse16x #{version} (pro)", shell_output("#{bin}/du16x --version").strip
    (testpath/"folder/file").write "DiskUse16x"
    report = JSON.parse(shell_output("#{bin}/diskuse16x scan #{testpath}/folder --json"))
    assert_equal "pro", report["edition"]
  end
end
