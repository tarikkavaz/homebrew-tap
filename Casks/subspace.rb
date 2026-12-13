cask "subspace" do
  version "0.1.13"
  sha256 "6ad94e6298072f91088bbbd70d09c00be71ea8768b6491eb35e2203c252d6819"

  url "https://casks.kavaz.org/subspace/Subspace-#{version}.zip"
  name "Subspace"
  desc "Remote desktop client for Macs (Screen Sharing) and Linux or Windows (RDP)"
  homepage "https://tarik.kavaz.org/apps/subspace/"

  auto_updates true
  depends_on macos: :sequoia

  app "Subspace.app"

  zap trash: [
    "~/Library/Application Scripts/com.tarikkavaz.subspace",
    "~/Library/Containers/com.tarikkavaz.subspace",
  ]
end
