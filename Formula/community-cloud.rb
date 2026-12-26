# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.25.1"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.1/community-cloud-macos-arm64.tar.gz"
      sha256 "f07e42bccdc2894246d7e841559102a09c08be109ab79055d9eb948555d21ed1"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.1/community-cloud-macos-x64.tar.gz"
      sha256 "8e91395dc06486d2228787fc663d1ce74c8254b335f4a244e4548ecb5bd86185"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.1/community-cloud-linux-arm64.tar.gz"
      sha256 "96d66f385d254a11690baf4d7eb36ca5c2b16d79cbca7653df29da8d7efd6cd0"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.1/community-cloud-linux-x64.tar.gz"
      sha256 "487b155eb433462abfb7f0a103e858ebf7e65d29ae4f996fa028ee539fb7a1a1"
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
