cask "warpdrive" do
  version "0.3.0"
  sha256 "8c65a3f552fe331671a2384e31202a348b9cb46c12a1fccac35b6f9801f2e2c1"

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
