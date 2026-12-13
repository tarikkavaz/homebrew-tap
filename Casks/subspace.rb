cask "subspace" do
  version "0.1.16"
  sha256 "ae7697233c4c79a3c020460fb18900dfb720edf41cf2cb095bdea3115a06dd66"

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
