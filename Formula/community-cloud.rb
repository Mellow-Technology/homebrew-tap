# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.27.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.27.0/community-cloud-macos-arm64.tar.gz"
      sha256 "66c8fd49cc0f522f1b0cb50df88ab702032ceab5825865b49e631a5a94a3d9be"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.27.0/community-cloud-macos-x64.tar.gz"
      sha256 "0d54a86cf5f21560185a04a29e4452ffb21bc88a6b4293ce04997de51065e4e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.27.0/community-cloud-linux-arm64.tar.gz"
      sha256 "be26ddfd3d2cf7e059d8c82784ab7d5f67aa9333b245a740ae6327208b75f02f"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.27.0/community-cloud-linux-x64.tar.gz"
      sha256 "ab9a9cd55772bf27de1e7f3fad18e36a8b6c702115989fdf70e74eb755e7df9f"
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
