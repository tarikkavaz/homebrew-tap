cask "onetake" do
  version "0.3.0"
  sha256 "eb1eda3fede7c9f9564bc318e17b3e6c76b8a96c49ec3d9df6eaa3397dfa8c39"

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
