cask "sennit" do
  version "1.0.33"
  sha256 "fb563143004f58d1a41e2126f6caa53dc10605e33cf7c5ce9ed31680a5c02c4c"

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
