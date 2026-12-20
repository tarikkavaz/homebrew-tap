cask "onetake" do
  version "0.4.0"
  sha256 "b7589ee2dadf8756be092fcc23e8b0bbc932c20c8ba9cb157e483c653436e9e4"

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
