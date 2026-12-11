class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.26.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 '8ac65ae439cf54de86fcfa513f3b6f85f099d1b98e763c43f57c73a055510faa'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'e00f722ab53727fb0051b91ce2478265ce024e677120bda144a194c8a78308a3'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 '339c8e75057e6f98622cc61ba4678243b16a64b30e4a4ab50c4f420de674bd33'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 'e8d04720aa539f215f5df6eb35d05eb66795fa67ee3b9e1098de8af7f28fee0c'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
