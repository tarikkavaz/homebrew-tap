cask "onetake" do
  version "0.1.1.1"
  sha256 "f12f4eb2d04e550639984ddefde216225571c6b5600123e7162535245db3d107"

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
