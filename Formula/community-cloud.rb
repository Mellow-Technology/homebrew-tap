# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.19.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.19.0/community-cloud-macos-arm64.tar.gz"
      sha256 "0a10cdb347b79b38274900043f33b27b541609dc0b51958f2085fd867c3bb89c"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.19.0/community-cloud-macos-x64.tar.gz"
      sha256 "fdd0ee6657bb2bd365fabfcef1e5ae38b1ecb4b9f0941862ee1bef8a8099f7ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.19.0/community-cloud-linux-arm64.tar.gz"
      sha256 "866beefac07c1c04be9e74808fc0313b92fd48b9db754e4e14b9424fa93d113a"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.19.0/community-cloud-linux-x64.tar.gz"
      sha256 "694d770ac2147138fd9abbb4825127b23b8c03cad12dbf4a1e85b083a2c42b51"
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
