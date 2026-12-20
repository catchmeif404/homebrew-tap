class Infrawalk < Formula
  desc "Explore cloud infrastructure and dependencies on a local 3D map"
  homepage "https://github.com/catchmeif404/infrawalk"
  version "0.2.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/catchmeif404/homebrew-tap/releases/download/infrawalk-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:  "9294688f92161a7ce68004037425b228b18b85e172a07d0d947c75f09a794f22"
    sha256 cellar: :any_skip_relocation, sequoia:        "b077e0cad6f9faf0178c77353957d1293fb8cb12707c072810cbdf017d3b11cd"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "b3b2a95238df5e4b70869ccd7fbcc76e7bedd65528e937774a77094a55e0a4e0"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "3e65d02a3614fb2b4f5d479d3a3f598d98a790f616a586d37f89dc1f6c9fac51"
  end

  on_macos do
    on_arm do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_darwin_arm64.tar.gz"
      sha256 "ebe1ccffc2f9f24c033a56402f00498f1e7dffa2043ec49cac8770307c8dafb2"
    end

    on_intel do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_darwin_amd64.tar.gz"
      sha256 "eb3e1742fa5df38d6e8edb48e0ecf0e86b5845fa7df3800cc472144abf285803"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_linux_arm64.tar.gz"
      sha256 "17fed8d7c7653232a7d7365805c29a07801a110927764587215afa382bfb2d98"
    end

    on_intel do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_linux_amd64.tar.gz"
      sha256 "ec994c370e94a612d2ef3ff0a133b229caeeb5fb71f835e7ccd55b2b0d9be484"
    end
  end

  def install
    bin.install "infrawalk", "infrawalk-plugin-cloudflare", "infrawalk-plugin-railway", "infrawalk-plugin-supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infrawalk --version")
    system bin/"infrawalk", "init", "sample"
    system bin/"infrawalk", "validate", "sample"
    system bin/"infrawalk", "benchmark", "sample", "--format", "json"
    %w[cloudflare railway supabase].each do |provider|
      assert_path_exists bin/"infrawalk-plugin-#{provider}"
    end
  end
end
