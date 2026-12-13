cask "subspace" do
  version "0.1.12"
  sha256 "8afaf03e9dc768fac6cad5828ccc9d95ae783892acfe26c55e960de759c73e6b"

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
