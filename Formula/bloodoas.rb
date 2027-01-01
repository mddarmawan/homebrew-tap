class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.20.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.20.0/bloodoas-macos-arm64"
      sha256 "0fdc99b48df108f8d356c6ac867abc814bee59662928909cd983ab5d57c98df5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.20.0/bloodoas-linux-x64"
      sha256 "33c56a3de072189a6c5e193d19d48c1b9b6086bc831a2cc0d751dd8e591322e5"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.20.0/bloodoas-linux-arm64"
      sha256 "6a7b7044fb88e696bdbe544b84aa865e461e6f59ce3abd6fd8646b3943d7dab5"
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
