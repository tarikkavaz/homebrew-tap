cask "warpdrive" do
  version "0.2.0"
  sha256 "1ac25a0051943a3e6139dc8f907d604570ea100e562246315a4abda07fe0ce5b"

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
