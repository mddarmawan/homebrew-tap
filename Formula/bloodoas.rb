class Bloodoas < Formula
  desc "Catch breaking OpenAPI changes, explain them, and get a fixed spec"
  homepage "https://github.com/mddarmawan/bloodoas"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.13.0/bloodoas-macos-arm64"
      sha256 "3f1a4d6f8924174e0bb8fc51970c0f61a6793878a6266f59d4598605079e3bea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.13.0/bloodoas-linux-x64"
      sha256 "40ceac6a1762959fe24a3f2d0ccbb50071eaf8a9016885687110a73747bbcd0b"
    end
    on_arm do
      url "https://github.com/mddarmawan/bloodoas/releases/download/v0.13.0/bloodoas-linux-arm64"
      sha256 "46d5ffd77efbec8bd4f6b285df077e4658d880852b144e1668fb22792f3bb46f"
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
