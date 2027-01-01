class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.14.0/bloodoas-macos-arm64"
      sha256 "d06cf2dd9bb618e00bc330801bd2dea3a73e9457dac159873140fb00fd036311"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.14.0/bloodoas-linux-x64"
      sha256 "94fceaf766b03f599c8b00256543a2d9144cc0c50c4754f002b5d30796223f5c"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.14.0/bloodoas-linux-arm64"
      sha256 "0b1fa39e9948f5d8c688dbbc170a7c671d7d8903e30aac7965883106eb97b8d9"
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
