cask "bloodtv" do
  version "0.9.0"
  sha256 "8a52f92e95a02e04d083e2986275b26dc48572f5bcc66b2ef2706fc9d93e65f3"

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
