# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.21.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.0/community-cloud-macos-arm64.tar.gz"
      sha256 "1736e12b9e533b6bef3346e740883e19e9594c7b011409803b633f1ce5297e2e"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.0/community-cloud-macos-x64.tar.gz"
      sha256 "d6f0a74df70465eb03b324337c476f31a352c41c5d317ff7802149902e1ceda9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.0/community-cloud-linux-arm64.tar.gz"
      sha256 "ebffaadda946cb5cd8c4afb364d6ecd636213d967f3406919be5f3f4e1cf43be"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.0/community-cloud-linux-x64.tar.gz"
      sha256 "5abcc587505cc9d5a9a29ed985816e19ce3f531342a7dbf7e43ede16c12a209f"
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
