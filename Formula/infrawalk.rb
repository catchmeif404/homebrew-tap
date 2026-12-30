class Infrawalk < Formula
  desc "Explore cloud infrastructure and dependencies on a local 3D map"
  homepage "https://github.com/catchmeif404/infrawalk"
  version "0.3.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/catchmeif404/homebrew-tap/releases/download/infrawalk-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:  "3fdd5e029f3327147cf3f9ff8c149eb3574193d481331e79c2841b6673e5aa24"
    sha256 cellar: :any_skip_relocation, sequoia:        "ee1161aa2a5cc53880114071bee6031f20d161da0337933ae92a4c5442d5511d"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "01be585cd521d607986eeef2b88e8b09841b8055961e3fd5911b0a8c6f386385"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "efced24f2736128f7def71f2cac3826c362bfca5f0b102e780578b987488bb44"
  end

  on_macos do
    on_arm do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_darwin_arm64.tar.gz"
      sha256 "a180b87fee36f6782c4a794fbd0ca5750f9dbb18ad9146d2250251879588a2cc"
    end

    on_intel do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_darwin_amd64.tar.gz"
      sha256 "8fac7ba96f20890a09f1b817f0fa994e312e4b8479daed0c06b14629c3c62dfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_linux_arm64.tar.gz"
      sha256 "9514a61a773ab0bd9af138fd9cf7b183cf8f85886120fc66ebe3f76b24a19e1c"
    end

    on_intel do
      url "https://github.com/catchmeif404/infrawalk/releases/download/v#{version}/infrawalk_#{version}_linux_amd64.tar.gz"
      sha256 "06cf4280cfdcf1f50f01616b0a9209150ca0222fb35a445fbd8acc6b6a83528d"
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
