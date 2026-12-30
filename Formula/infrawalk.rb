class Infrawalk < Formula
  desc "Explore cloud infrastructure and dependencies on a local 3D map"
  homepage "https://github.com/catchmeif404/infrawalk"
  version "0.3.0"
  license "Apache-2.0"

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
