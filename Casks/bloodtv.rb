cask "bloodtv" do
  version "0.7.0"
  sha256 "6249a24444f79ae2820fe4bfde264d97d4bc939343edd1139c36e524b0f76930"

  url "https://github.com/isbkch/bloodtv/releases/download/v#{version}/BloodTV-#{version}-macos-arm64.zip"
  name "BloodTV"
  desc "Native IPTV player"
  homepage "https://bloodtv.isbkch.me/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "BloodTV.app"

  uninstall quit: "dev.bloodtv.BloodTV"

  zap trash: [
    "~/Library/Application Support/BloodTV",
    "~/Library/Caches/dev.bloodtv.BloodTV",
    "~/Library/HTTPStorages/dev.bloodtv.BloodTV",
  ]
end
