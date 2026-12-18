# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.18.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.0/community-cloud-macos-arm64"
      sha256 "7b9a8f4b992b89ca879af42a11604eab834d48d22eb7ee0fe1615960098e52df"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.0/community-cloud-macos-x64"
      sha256 "0a53b84402f3b10caf26ffeae5b381dc707cbd1d61f7ae4a7c1001cca23bf7db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.0/community-cloud-linux-arm64"
      sha256 "81eba29d63fa29b591ce25f133093e78864cbc4e37608d6de3f67d36593568cb"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.18.0/community-cloud-linux-x64"
      sha256 "5e7333a8e5bc5e5b1dba0f448ea665f06d9dfcaa85c670b1bd351d28b3f67363"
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
