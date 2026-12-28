# Written by scripts/release/homebrew.ts in Mellow-Technology/community-cloud
# when the installer is released. Change the template there, not this.
class CommunityCloud < Formula
  desc "Build and run a Kubernetes cloud of your own, on your own machines"
  homepage "https://github.com/Mellow-Technology/community-cloud"
  version "0.26.0"
  license "LGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.26.0/community-cloud-macos-arm64.tar.gz"
      sha256 "5d423f2162a66fb460c94ad6b411b71a29448d4aa375fce0ee031961557d9f88"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.26.0/community-cloud-macos-x64.tar.gz"
      sha256 "51cfbddb1f0bb183ab558335e30966f755d5e9d83623d03f043b17896bd8559c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.26.0/community-cloud-linux-arm64.tar.gz"
      sha256 "8ed079c3c452c5fa8b0beaf22c54984e9101add8fd59b263c06cecc89bb23924"
    end
    on_intel do
      url "https://github.com/Mellow-Technology/community-cloud/releases/download/installer-v0.26.0/community-cloud-linux-x64.tar.gz"
      sha256 "53126ed33aa3893155d0fadf6f479c89a3350d19cbf58a6bf610a4b3ba6277f0"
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
