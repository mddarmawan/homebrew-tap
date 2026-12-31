class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.11.0/bloodoas-macos-arm64"
      sha256 "07d953ad400b9371725f8e5051b6df0f6ef64090f2fd1c066d52d47d1b8b394d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.11.0/bloodoas-linux-x64"
      sha256 "2853ba6a9c966b71fdf52af1f3e8e06fc89f3e3dc20d0e6e555bd98b3e4ff5fd"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.11.0/bloodoas-linux-arm64"
      sha256 "8bafec6d9d6aea52d6e0b8ae0e346da35df266332722cb6e6c886ebeef4209e4"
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
