# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.20.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.20.0/community-cloud-macos-arm64.tar.gz"
      sha256 "382bed86229f097a189599a29d1d9024292683d0197b456a221bd3dfe626242a"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.20.0/community-cloud-macos-x64.tar.gz"
      sha256 "a093981a82fd49a3bdc348e6acc3729f8370e9c534e4991bea556ab29beef46e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.20.0/community-cloud-linux-arm64.tar.gz"
      sha256 "830d989adfe1443fc318c8401adde02fcffee0bac1552acba6e900b7d18adf18"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.20.0/community-cloud-linux-x64.tar.gz"
      sha256 "938a10ae8724d186dfdfffb7fcdda790724345c50dcb05c052caa2d72b986773"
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
