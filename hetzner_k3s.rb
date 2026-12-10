class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.25.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 'e90760149cf9697065f92d37e348dbdf8973e9b4b3e9319ed5023b771857b853'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 '081d1c3e162726bd76c2738e3ff62af52d3db910da664c5561f6c671a710b2c7'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 'ef77d97e048563def291de61dd45b1da14294fec404fab182bfa40515e83a9fe'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '0f1ab5939980e453dd03aaa6d25be615cf56f45fb4899bcb76892243c74309f2'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
