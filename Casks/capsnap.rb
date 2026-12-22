cask "capsnap" do
  version "1.0.0"
  sha256 "853f56761764f4d6d8614ec11648ba23b42a6f7aaf48ff53f2adeab59d0071f2"

  url "https://github.com/sobamemil/capsnap/releases/download/v#{version}/CapSnap-#{version}.dmg",
      verified: "github.com/sobamemil/capsnap/"
  name "CapSnap"
  desc "Zero-permission Korean/English input switcher triggered on Caps Lock"
  homepage "https://github.com/sobamemil/capsnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "CapSnap.app"

  uninstall quit: "app.sobalabs.capsnap"

  zap trash: "~/Library/Preferences/app.sobalabs.capsnap.plist"
end
