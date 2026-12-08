cask "harbor" do
  version "0.1.2"
  sha256 "a169797026306cc3170684555529d20860c74c633c43d0674533ca616a781e0b"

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
