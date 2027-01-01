class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.19.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.19.0/bloodoas-macos-arm64"
      sha256 "6a075e667462e7e493eb9b829b904894da7b8356dd0eb7e9a95f3dcd57d79e59"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.19.0/bloodoas-linux-x64"
      sha256 "2b61cd56f64f651380e77a178f30644ff64eca3d85808b4fcdd41ccc6e03e05c"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.19.0/bloodoas-linux-arm64"
      sha256 "18ae83c5f16ee62a7bb07cecfed8da597e76030d75b1f9ee05fd32b765c4b814"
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
