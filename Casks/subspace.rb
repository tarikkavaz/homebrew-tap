cask "subspace" do
  version "0.1.1"
  sha256 "7cc53ef4b9c3fdb91935cd7e70f762ccd2c1c52ee227b05c9fadfd228a89faf3"

  url "https://casks.kavaz.org/subspace/Subspace-#{version}.zip"
  name "Subspace"
  desc "Remote desktop client for Macs (Screen Sharing) and Linux or Windows (RDP)"
  homepage "https://tarik.kavaz.org/"

  auto_updates true
  depends_on macos: :sequoia

  app "Subspace.app"

  zap trash: [
    "~/Library/Application Scripts/com.tarikkavaz.subspace",
    "~/Library/Containers/com.tarikkavaz.subspace",
  ]
end
