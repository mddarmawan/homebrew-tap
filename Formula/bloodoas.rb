class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.21.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.21.0/bloodoas-macos-arm64"
      sha256 "c38f6de29a5d0b6f0247dabfa9d2e65544d1697f27574de87ea841e8884452a6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.21.0/bloodoas-linux-x64"
      sha256 "ae88376087fe6357ca99459c4b64ad75240c55b0d88919dd5c9db4b0a8d55cdf"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.21.0/bloodoas-linux-arm64"
      sha256 "dd2636f277cb1bdc29c66fcbb13df7ce77e6e88eb20352020761f63f55adfc1f"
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
