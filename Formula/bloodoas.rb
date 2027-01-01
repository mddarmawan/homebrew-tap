class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.18.0/bloodoas-macos-arm64"
      sha256 "5412ea4d713db24eb2874bbe1c5457c6c96d1a3abf3264b4663e4f8e798ac69b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.18.0/bloodoas-linux-x64"
      sha256 "079c2355ef0391d95dcfdb65ac9eda421c1acfff6121fcd9bc3c12303c376caa"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.18.0/bloodoas-linux-arm64"
      sha256 "1112cf713e5f6fbc4701022d1db80153f05c3ac9fb234b34fbc3249851f5c736"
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
