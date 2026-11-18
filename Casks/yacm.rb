cask "yacm" do
  version "1.0.0"
  sha256 "bf5d2ee92d20233e0913731012cc8403280d0cb58b30ef20a0c8e8411753cfdc"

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
