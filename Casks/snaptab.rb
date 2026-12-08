cask "snaptab" do
  version "1.0.0"
  sha256 "425118438527a6c4d55604f6baa97d862105dda8511c874d4aa541e08155f327"

  url "https://github.com/aaygupta/SnapTab/releases/download/v#{version}/SnapTab.dmg"
  name "SnapTab"
  desc "Minimal, fast, native window switcher"
  homepage "https://github.com/aaygupta/SnapTab"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SnapTab.app"

  uninstall quit: "com.snaptab.app"

  zap trash: "~/Library/Preferences/com.snaptab.app.plist"
end
