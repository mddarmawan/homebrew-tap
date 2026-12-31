class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.12.1/bloodoas-macos-arm64"
      sha256 "319ea21469f0fe553c1fcbe822ee96bb1dc8bc2ca2287ca5378395205234dba5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.12.1/bloodoas-linux-x64"
      sha256 "d752147c682d0214478c82b75751c1965745df77afb9f59ed1f34f2e91baea42"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.12.1/bloodoas-linux-arm64"
      sha256 "67655f404e5ed5ca35a046206727ed5438255a46e8767be37880bb4bb4a8cf55"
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
