# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.23.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.23.0/community-cloud-macos-arm64.tar.gz"
      sha256 "ecf2b07415fe2ae23b2b9691edb201c0e03ea23154433c530cf8d89bb04ca29b"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.23.0/community-cloud-macos-x64.tar.gz"
      sha256 "c5a0065b3e33e67a20bb8f3a4d82bdcb07127a02ccf7bd20c6a2be5aca6b22cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.23.0/community-cloud-linux-arm64.tar.gz"
      sha256 "2919d32c9d573850c1937725c529ae64e80feb621762090472e160eea1269ca9"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.23.0/community-cloud-linux-x64.tar.gz"
      sha256 "7747d9c98a8494beaa3f7b709117be5177b0ab00f70cdbe87fa3e4a9573327ec"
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
