cask "bloodtv" do
  version "0.6.5"
  sha256 "92d3d67a326e6127fe4f3d9e9f92b600f3a90d4187d27c643cac86745e89c416"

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
