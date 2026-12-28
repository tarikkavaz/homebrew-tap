cask "warpdrive" do
  version "0.4.0"
  sha256 "2273e38cd46b7e4ca26889ce16552bdbe629ab97607962b6379c0ab8a448089f"

  url "https://casks.kavaz.org/warpdrive/WarpDrive-#{version}.zip"
  name "WarpDrive"
  desc "Dual-pane file manager for local and remote files"
  homepage "https://casks.kavaz.org/warpdrive/"

  auto_updates true
  depends_on macos: :sonoma

  app "WarpDrive.app"

  zap trash: [
    "~/Library/Application Support/com.tarikkavaz.WarpDrive",
    "~/Library/Caches/com.tarikkavaz.WarpDrive",
    "~/Library/HTTPStorages/com.tarikkavaz.WarpDrive",
    "~/Library/Preferences/com.tarikkavaz.WarpDrive.plist",
  ]
end
