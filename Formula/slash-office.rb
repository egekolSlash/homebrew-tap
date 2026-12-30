# Homebrew formula for Slash Office. Lives in github.com/egekolSlash/homebrew-tap as Formula/slash-office.rb.
# Installs the prebuilt universal app from the public slash-office-releases repo (the source repo is private).
# Homebrew does not quarantine formula downloads, so Gatekeeper does not block the app.
# sha256 is the one scripts/release.sh writes to build/release/SlashOffice.zip.sha256.
class SlashOffice < Formula
  desc "Mac workspace for parallel Claude Code agents, with a little office view"
  homepage "https://github.com/egekolSlash/slash-office-releases"
  url "https://github.com/egekolSlash/slash-office-releases/releases/download/v0.6.8/SlashOffice.zip"
  sha256 "b200eaf347da60bc29083347f70d69a7804cc6743a575e18d095221378ec5108"
  license "MIT"

  depends_on macos: :tahoe

  def install
    # Homebrew enters the archive's only folder, SlashOffice.app itself.
    (prefix/"SlashOffice.app").install "Contents"
  end

  def caveats
    <<~EOS
      Slash Office was installed to:
        #{opt_prefix}/SlashOffice.app
      Homebrew can't write to /Applications. Open it with:
        open #{opt_prefix}/SlashOffice.app
      and keep it in the Dock (right-click its icon › Options › Keep in Dock).
    EOS
  end

  test do
    assert_predicate prefix/"SlashOffice.app/Contents/MacOS/AgentOffice", :executable?
  end
end
