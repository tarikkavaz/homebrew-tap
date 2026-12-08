cask "harbor" do
  version "0.1.1"
  sha256 "8c8392b70414f8e4fb0bd85ebe3485ca3b4d97cc14cf41abe801a78261ed9c3a"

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
