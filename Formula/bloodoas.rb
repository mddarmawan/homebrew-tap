class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.13.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.13.1/bloodoas-macos-arm64"
      sha256 "a3d3051f046e19a10a7fff8e9dbf259ed28735d37e7c9fc208e298237a8e056e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.13.1/bloodoas-linux-x64"
      sha256 "3aa2d68cea139d82ac233b031eaa1a992a3e3161ce760851aac40ed89b34897b"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.13.1/bloodoas-linux-arm64"
      sha256 "2f8a80111938563e5535c9ea474db7add92bc0f9ea6b8d0c96770dce92cb9c37"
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
