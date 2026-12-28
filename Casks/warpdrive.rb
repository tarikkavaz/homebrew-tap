cask "warpdrive" do
  version "0.4.4"
  sha256 "f6c286bb58b97a8a5aa66eb6bc8db4a8b114fc44caee65c6041a7e832232fa8a"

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
