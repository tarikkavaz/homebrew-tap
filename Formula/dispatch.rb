class Dispatch < Formula
  desc "Release CLI for Mac apps: sign, notarize, DMG, Sparkle appcast, cask bump"
  homepage "https://github.com/tarikkavaz/Dispatch"
  url "https://github.com/tarikkavaz/Dispatch/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "db09663f799e91466fecb01f3876ea387061a56752755badbbee845635b2992b"
  license "MIT"
  head "https://github.com/tarikkavaz/Dispatch.git", branch: "master"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sequoia

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/dispatch"
    pkgshare.install "skills", "schema", "config.example.json"
  end

  def caveats
    <<~EOS
      Write the user config (signing identity, upload server, tap) once:
        dispatch setup

      Optional agent skill for Claude Code and Codex:
        ln -sfn #{opt_pkgshare}/skills/dispatch-release ~/.claude/skills/dispatch-release
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dispatch --version")
    assert_match "dispatch init", shell_output("#{bin}/dispatch check 2>&1", 1)
  end
end
