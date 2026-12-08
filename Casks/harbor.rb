cask "harbor" do
  version "0.2.0"
  sha256 "7de51c2d6b4f6ed0c4af1acb4618cd8c2aff3b21da92ddc1c3b722700791ad4e"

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
