cask "sennit" do
  version "1.0.34"
  sha256 "e12d6b4c1e3c094b6f74e968ff99604188123a7ad24dbf73e6c078211acfc648"

  url "https://github.com/bostrot/sennit/releases/download/v#{version}/Sennit-#{version}-macos.zip"
  name "Sennit"
  desc "Unified messenger for Matrix and mautrix bridges"
  homepage "https://erictrenkel.com/apps/sennit/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Sennit.app"

  uninstall quit: "com.bostrot.weft"

  zap trash: [
    "~/Library/Application Scripts/com.bostrot.weft",
    "~/Library/Application Scripts/com.bostrot.weft.WeftWidget",
    "~/Library/Application Support/com.bostrot.weft",
    "~/Library/Caches/com.bostrot.weft",
    "~/Library/Containers/com.bostrot.weft",
    "~/Library/Containers/com.bostrot.weft.WeftWidget",
    "~/Library/Group Containers/D4U2L824A5.group.com.bostrot.weft",
    "~/Library/Preferences/com.bostrot.weft.plist",
    "~/Library/Saved Application State/com.bostrot.weft.savedState",
  ]
end
