cask "warpdrive" do
  version "0.1.0"
  sha256 "e99635010c64e3471f1bafd8686a7d8aa5c9541fa5441bb32e94eb5750b1c012"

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
