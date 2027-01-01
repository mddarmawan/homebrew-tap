class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.16.0/bloodoas-macos-arm64"
      sha256 "0f45448e6c4c9c40abb217739af406cbe4f7223cd208989d73bdb868640f2125"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.16.0/bloodoas-linux-x64"
      sha256 "a85665e638296cdf7cbd4350dc56051a162e2d044746aeab456a1ca95912f06f"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.16.0/bloodoas-linux-arm64"
      sha256 "6c23ef96e1e513872f1324a6430d0ea145e47e8f5e9adf71d3953e2ff4a64f28"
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
