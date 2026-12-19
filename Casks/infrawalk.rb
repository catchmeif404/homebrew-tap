cask "infrawalk" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "0.1.0"
  sha256 arm:          "136a80e423725f1520b88a519058ba3dd5ede04b54f1658777f1749eee74e235",
         intel:        "1b7fc5156a6f25dbf53fbaf04e9ce5a9d66e94e8c4298e8471b25edf00334866",
         arm64_linux:  "47c1fcc072d974a1bd7269093b363fd9c72bd7e8cb757855f75429805d2b5b46",
         x86_64_linux: "c5abb0b7bbe0bb03f5f03cfd73a19011f3833c3722a660167730efef74b00e85"

  url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_#{os}_#{arch}.tar.gz"
  name "infrawalk"
  desc "Explore cloud infrastructure and dependencies on a local 3D map"
  homepage "https://github.com/catchmeif404/infrawalk"

  binary "infrawalk"
  binary "infrawalk-plugin-cloudflare"
  binary "infrawalk-plugin-railway"
  binary "infrawalk-plugin-supabase"
end
