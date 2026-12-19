# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.18.1"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.1/community-cloud-macos-arm64"
      sha256 "2a37c076e868f86d8a9a66893be4d475fecc8a6d99eeb5694077482e84a9e118"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.1/community-cloud-macos-x64"
      sha256 "6e7422fe4e161dd55cf97048e84d22bc2c967cd04552d0c7dc71af4b7e158f2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.1/community-cloud-linux-arm64"
      sha256 "b5061bb54dcbe00f3f34d832344bc3f0794460132432eb3d8c8b63eb02490cb3"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.1/community-cloud-linux-x64"
      sha256 "4597d6ba3894f66af6d2674452b539d931e8b60b3c6b7f099212ff173ff3104c"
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
