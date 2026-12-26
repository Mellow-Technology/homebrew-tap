# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.22.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.22.0/community-cloud-macos-arm64.tar.gz"
      sha256 "c3f151ea9e9bc90c0b2eaa368a8dcff6d7f0805cc00478d30c13dbca28d49026"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.22.0/community-cloud-macos-x64.tar.gz"
      sha256 "7b3ed61834848653c0f8cecc45c4dcf183c95300dc1e4515297c1e0a8e8bdb2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.22.0/community-cloud-linux-arm64.tar.gz"
      sha256 "5d1f78db979bb88c3f7dd4f74a225f0dbe4b3c80b7af43f4ea3cb0e0a5aed772"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.22.0/community-cloud-linux-x64.tar.gz"
      sha256 "0853d94f9aa08ccfa129e02b36f7856fe9993258be1d80c35c99fe8aaad6fa4d"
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
