class Infrawalk < Formula
  desc "Explore cloud infrastructure and dependencies on a local 3D map"
  homepage "https://github.com/catchmeif404/infrawalk"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_darwin_arm64.tar.gz"
      sha256 "136a80e423725f1520b88a519058ba3dd5ede04b54f1658777f1749eee74e235"
    end

    on_intel do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_darwin_amd64.tar.gz"
      sha256 "1b7fc5156a6f25dbf53fbaf04e9ce5a9d66e94e8c4298e8471b25edf00334866"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_linux_arm64.tar.gz"
      sha256 "47c1fcc072d974a1bd7269093b363fd9c72bd7e8cb757855f75429805d2b5b46"
    end

    on_intel do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_linux_amd64.tar.gz"
      sha256 "c5abb0b7bbe0bb03f5f03cfd73a19011f3833c3722a660167730efef74b00e85"
    end
  end

  def install
    bin.install "infrawalk", "infrawalk-plugin-cloudflare", "infrawalk-plugin-railway", "infrawalk-plugin-supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrawalk --version")
    system bin/"infrawalk", "init", "sample"
    system bin/"infrawalk", "validate", "sample"
    %w[cloudflare railway supabase].each do |provider|
      assert_path_exists bin/"infrawalk-plugin-#{provider}"
    end
  end
end
