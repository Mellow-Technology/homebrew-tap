# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.15.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.15.0/community-cloud-macos-arm64"
      sha256 "f0fd66fd305cbf956136a92839614f39082e12a256031b9ca58053d4e72ad062"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.15.0/community-cloud-macos-x64"
      sha256 "d9c8ef67548cb183344c1740411a20e78973bfefbb7a589e15405e2d0dfcf60d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.15.0/community-cloud-linux-arm64"
      sha256 "a58500d27a5cbc14a9f1341784904e924c22d0969151aa70aa53f0956fdbc9ae"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.15.0/community-cloud-linux-x64"
      sha256 "42843c6de84b841ae16d81eb1a9d9086721ddf753da9e02b5a3626a1b700cf7a"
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
