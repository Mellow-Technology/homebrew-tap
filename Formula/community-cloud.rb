# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.25.2"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.2/community-cloud-macos-arm64.tar.gz"
      sha256 "202cb3a697ad356054dc917a76759f6aac8ddadb602543ad2a40fe4a642f1b22"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.2/community-cloud-macos-x64.tar.gz"
      sha256 "ade3aa96cd1f2f8d9b0a3f826a9934404653a4aafbc940f9148ba6158ceeff46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.2/community-cloud-linux-arm64.tar.gz"
      sha256 "129805de0af96ba1a074c1e01801635a58ca72b29112ff4df3ebb9c853dd3dd5"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.25.2/community-cloud-linux-x64.tar.gz"
      sha256 "7b4ab3aeb29e564a22ad2bc783d220bbccd3eda72308c540193999846bfa0d1f"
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
