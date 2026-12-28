cask "bloodtv" do
  version "0.6.2"
  sha256 "a5f2dd72f6b0df601ff03e188eb07e8a2eafe43a490f61dc091b0fc78f6ef298"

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
