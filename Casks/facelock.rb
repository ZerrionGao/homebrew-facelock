cask "facelock" do
  version "1.0.0"
  sha256 "41203d1bbb93f21942f8e6462b2dbf983d75256857ab3f085ce5d4c942069216"

  url "https://github.com/ZerrionGao/homebrew-facelock/releases/download/v#{version}/FaceLock-#{version}.dmg",
      verified: "github.com/ZerrionGao/homebrew-facelock/"
  name "FaceLock"
  desc "Windows Hello USB IR face unlock, blink password fill, and walk-away auto-lock"
  homepage "https://facelock.yungu-link.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "FaceLock.app"

  uninstall launchctl: "dev.facelock.irhelper",
            quit:      "dev.facelock.FaceLock"

  zap trash: [
    "~/Library/Application Support/FaceLock",
    "~/Library/Logs/FaceLock",
    "~/Library/Preferences/dev.facelock.FaceLock.plist",
  ]
end
