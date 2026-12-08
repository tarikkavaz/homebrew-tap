cask "harbor" do
  version "0.1.0"
  sha256 "c72a838f6e1b8efc19d8b8027b7a371f6e7ed5c2695d92f0a62a66268f60e416"

  url "https://casks.kavaz.org/harbor/Harbor-#{version}.zip"
  name "Harbor"
  desc "Menu bar dashboard for local dev servers and their ports"
  homepage "https://tarik.kavaz.org/"

  auto_updates true
  depends_on macos: :sonoma

  app "Harbor.app"

  zap trash: [
    "~/Library/Caches/com.tarikkavaz.harbor",
    "~/Library/HTTPStorages/com.tarikkavaz.harbor",
    "~/Library/Logs/Harbor",
    "~/Library/Preferences/com.tarikkavaz.harbor.plist",
  ]
end
