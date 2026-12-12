cask "tailscale-host-monitor" do
  version "1.2.1"
  sha256 "69da05578903ba90f14a3232d07b9032ab464df32b5f21addbdc0679e96ad57e"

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
