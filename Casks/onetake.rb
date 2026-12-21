cask "onetake" do
  version "0.5.1"
  sha256 "6d35c5304103f35a313522070d491560bb19a768b8111c4e07c2d5d25bda2f56"

  url "https://casks.kavaz.org/onetake/OneTake-#{version}.zip"
  name "OneTake"
  desc "Screen recorder with automatic zooms, smooth cursor and webcam"
  homepage "https://casks.kavaz.org/onetake/"

  auto_updates true
  depends_on macos: :sequoia

  app "OneTake.app"

  zap trash: [
    "~/Library/Application Support/com.tarikkavaz.onetake",
    "~/Library/Caches/com.tarikkavaz.onetake",
    "~/Library/Containers/com.tarikkavaz.onetake",
    "~/Library/HTTPStorages/com.tarikkavaz.onetake",
    "~/Library/Preferences/com.tarikkavaz.onetake.plist",
  ]
end
