# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.16.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.16.0/community-cloud-macos-arm64"
      sha256 "453aead70cc8400752d2efbff1e7f4958320e3a81497b1bee270188872846d51"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.16.0/community-cloud-macos-x64"
      sha256 "a45c64c59bc45d2ea1bc596a0bbed667b2c7c601f08899849a6ae0df1d9d4be3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.16.0/community-cloud-linux-arm64"
      sha256 "f0667d46ff72e1662b7ccc2f024a3dd7307e23774fba2a395810c18cebb16555"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.16.0/community-cloud-linux-x64"
      sha256 "096b0725134ec3863e1b1b77cfcf7db1bfc8083c75f4aa60193f5fdcff30e3a0"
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
