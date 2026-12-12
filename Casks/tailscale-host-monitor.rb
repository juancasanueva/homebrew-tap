cask "tailscale-host-monitor" do
  version "1.1.1"
  sha256 "7381c7822cfb6d98ef22b0494e695fa96210ee5e225235399e17a8ea9506d4df"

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
