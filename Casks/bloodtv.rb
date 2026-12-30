cask "bloodtv" do
  version "0.8.2"
  sha256 "dc2b9a092f94367c339aad7db4c4b18e41e94227ee29d3f959679f9429f30867"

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
