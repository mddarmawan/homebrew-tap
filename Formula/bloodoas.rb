class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.17.0/bloodoas-macos-arm64"
      sha256 "cef3d27bfa56436039db25cb9d1cad61883023e5a748485d3ee5ab27bc936ac9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.17.0/bloodoas-linux-x64"
      sha256 "6e1b21e8b430423e9b23fc8172d1e3d0bfd4a4345167f054c3b16ba8a0f482b8"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.17.0/bloodoas-linux-arm64"
      sha256 "d27ed0c8b17c3540368b2e304ed06b49927a2e2958a906274a2d0584861b7588"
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
