cask "yacm" do
  version "1.3.0"
  sha256 "e31d2c606299a91405149672bf66e9ba4dcff4116cee5bf1858c768f63b40417"

  url "https://github.com/yacm-app/yacm/releases/download/v#{version}/YACM-#{version}-macos.dmg",
      verified: "github.com/yacm-app/yacm/"
  name "YACM"
  desc "Connection manager for SSH, telnet and serial consoles"
  homepage "https://yacm.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "YACM.app"

  zap trash: [
    "~/Library/Application Support/YACM",
    "~/Library/Caches/app.yacm.YACM",
    "~/Library/WebKit/app.yacm.YACM",
  ]
end
