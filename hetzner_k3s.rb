class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.26.1'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.1/hetzner-k3s-macos-arm64', using: :curl
      sha256 'dc5ed9be5862c47a45ca777480c2660ffa79a1557f7a0d7cbc9974e6517e9217'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.1/hetzner-k3s-macos-amd64', using: :curl
      sha256 '488b06875b694c14fbf07dd3072cbc7db3d80d44762a73048d83a1cbc5cfaad3'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.1/hetzner-k3s-linux-arm64', using: :curl
      sha256 'a0ec66870535ab09a51adcc68dc20080d91705ab76741f883f83e3efb407b350'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.26.1/hetzner-k3s-linux-amd64', using: :curl
      sha256 '621f4b2d5b6a5c5534b8a36cfcca736f1029c0cac82c2d39a2d2e599d5f2e9c2'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
