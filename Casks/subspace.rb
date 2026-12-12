cask "subspace" do
  version "0.1.10"
  sha256 "99e46589c24cef64019bdf491e9e7063a02776f79bed4470222e2e697c5da595"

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
