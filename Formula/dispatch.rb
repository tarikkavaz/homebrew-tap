class Dispatch < Formula
  desc "Release CLI for Mac apps: sign, notarize, DMG, Sparkle appcast, cask bump"
  homepage "https://github.com/tarikkavaz/Dispatch"
  url "https://github.com/tarikkavaz/Dispatch/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "64feb93acba07a830b24b62612c7a9d5ec3d08ac069413d6f5e31dca18b3447b"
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
