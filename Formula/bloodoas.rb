class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.22.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.22.0/bloodoas-macos-arm64"
      sha256 "500eb658871024b0594d47fefd8991190d27cf5a3a12d1baf8de1ccb8a00ac0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.22.0/bloodoas-linux-x64"
      sha256 "d5e5ac28ff615a213f8db6739d9a8817e311da52629c56bf56dab7b33e0610a4"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.22.0/bloodoas-linux-arm64"
      sha256 "499c834ece7c5af4bb3c5bcb5d37699dda2275bb9143945755097e6a2472b8ef"
    end
  end

  def install
    asset = Dir["bloodoas-*"].first
    odie "bloodoas: no prebuilt binary for this platform" if asset.nil?
    bin.install asset => "bloodoas"
  end

  test do
    assert_match "bloodoas #{version}", shell_output("#{bin}/bloodoas --version")
  end
end
