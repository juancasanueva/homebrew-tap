cask "tailscale-host-monitor" do
  version "1.1.2"
  sha256 "f5b5aa12f038919ef1bb1e33c3be0cd79d93fae32892435ede012aebdab3e38a"

  url "https://github.com/juancasanueva/tailscale-host-monitor/releases/download/v#{version}/Tailscale-Host-Monitor-#{version}-macos-arm64.zip"
  name "Tailscale Host Monitor"
  desc "Monitor for tailnet machines with SSH vitals and an embedded terminal"
  homepage "https://github.com/juancasanueva/tailscale-host-monitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Tailscale Host Monitor.app"

  zap trash: [
    "~/.config/TailscaleHostMonitor",
    "~/Library/Caches/TailscaleHostMonitor",
    "~/Library/Preferences/com.juancasanueva.tailscale-host-monitor.plist",
    "~/Library/Saved Application State/com.juancasanueva.tailscale-host-monitor.savedState",
  ]
end
