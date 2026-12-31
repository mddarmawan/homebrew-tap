class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.12.0/bloodoas-macos-arm64"
      sha256 "066b70f6ecb1a2d18a2972de4dcef5c7789836a8b12c9f5efb38fa005cf762ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.12.0/bloodoas-linux-x64"
      sha256 "0bbc9edae1f71d29d8daf3bb6847150fa437db80d36f14b037d86a87e64b8209"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.12.0/bloodoas-linux-arm64"
      sha256 "e461aa6f1e093742e3aed81d4b79e33a6a979f1983838d408e588c9c65af6489"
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
