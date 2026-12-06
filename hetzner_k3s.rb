class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.22.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.22.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 'e5c10db9ba09c106cb2d8ed4894be1c03f4f4f33f63c09950b837fe70685c483'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.22.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'f13a9ad2ddf16cb17f91d0f14e61dae371cccbce5d3c2f894b0ba753347d67d1'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.22.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 'a92523ed170628a6b390d1e9beb07db552ac118e600907d5af997ce5fedfea10'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.22.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '5e91d2685d0c62a51b2e9380fb50ba9954e764730f5cc93b4c00f12365e52223'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
