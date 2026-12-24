# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.21.1"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.1/community-cloud-macos-arm64.tar.gz"
      sha256 "a9048e5d3417185dbd7e50ef3211ca769f2d0907eafdc99d0d99725d9b5f8adb"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.1/community-cloud-macos-x64.tar.gz"
      sha256 "ee0d18b44bca5935f97876dc18f948111e9f07dc13231a8451ea51b93d83ba8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.1/community-cloud-linux-arm64.tar.gz"
      sha256 "d91f2ce04c462daa1357f1d8d77e94b091e5d58b1ff20716ea6fd4ec09f0afbc"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.21.1/community-cloud-linux-x64.tar.gz"
      sha256 "e91098c4d7fb9cbb5b413ec26a80274253c7a988cc2ce0f30d7bb3041839203b"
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
