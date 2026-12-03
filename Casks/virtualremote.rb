cask "virtualremote" do
  version "0.4.3"
  sha256 "e3f9b877e3e109fb9e03e0132bb9c8503b103188a51dbce117e8ba7e1bd4f7c9"

  url "https://casks.kavaz.org/virtualremote/VirtualRemote-#{version}.zip"
  name "VirtualRemote"
  desc "Menu bar remote for media playing on another computer on the network"
  homepage "https://tarik.kavaz.org/"

  auto_updates true
  depends_on macos: :sonoma

  app "VirtualRemote.app"

  zap trash: "~/Library/Preferences/org.kavaz.VirtualRemote.plist"
end
