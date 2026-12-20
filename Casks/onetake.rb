cask "onetake" do
  version "0.2.0"
  sha256 "735a49baa2d0794c050d50397f2820919464e7df1a54adfafb13d2503c0a7287"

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
