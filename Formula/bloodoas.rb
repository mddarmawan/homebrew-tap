class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.15.0/bloodoas-macos-arm64"
      sha256 "2ab96f8ecfd90a9e407e663ac41bc0d89e7f685bfaf6f6801de0e2e45ac33047"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.15.0/bloodoas-linux-x64"
      sha256 "0e815aa1d2826832d16148c95bdab314d25dbc341ffc2ed380b21ddb802809f2"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.15.0/bloodoas-linux-arm64"
      sha256 "1e4df3977a847ba9ab8c43098c7363b5c57e67ba4d8c43dc7f8d1535c2e7f11e"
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
