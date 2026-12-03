cask "simcleaner-pro" do
  version "1.0"
  sha256 "095de253aeab0ddb9fb02a82c3d254ac625af34a409f692471fecbc49144dff3"

  url "https://github.com/Stepanokdev/SimCleaner/releases/download/pro-v#{version}/SimCleaner-Pro.dmg"
  name "simcleaner-pro"
  desc "App that manages Xcode simulators on-disk"
  homepage "https://simcleaner.com/"

  livecheck do
    url "https://simcleaner.com/updates/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :golden_gate

  app "SimCleaner Pro.app"

  zap trash: [
    "~/Library/HTTPStorages/stepanok.com.SimCleaner-Pro",
    "~/Library/Preferences/stepanok.com.SimCleaner-Pro.plist",
  ]
end
