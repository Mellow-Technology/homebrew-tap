# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.24.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.24.0/community-cloud-macos-arm64.tar.gz"
      sha256 "24317ab583ead2962e6757c6aadd041c07703f8d33ca242b2bb073c0bfb105bd"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.24.0/community-cloud-macos-x64.tar.gz"
      sha256 "e7299d7953b57ba560f93327b32a8f1afaeef4a443e0a606ce15fa02c55fb0ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.24.0/community-cloud-linux-arm64.tar.gz"
      sha256 "8eac49d38daa06b64dc453703de97ba28f557ef2d99f9265e903ded15db07063"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.24.0/community-cloud-linux-x64.tar.gz"
      sha256 "618bbc1d7b9e7302c5d906ad6d2f047bc9674c8caad819f25120269b4cad261a"
    end
  end

  def install
    bin.install Dir["community-cloud-*"].first => "community-cloud"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/community-cloud --version").strip
    assert_match "embed://", shell_output("#{bin}/community-cloud list-embedded")
  end
end
