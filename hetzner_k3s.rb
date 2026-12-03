class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.19.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.19.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 '85587ed88bbc3f94dcd715ae669f7bf639dac483b4bc1df5e702bcef35a9889f'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.19.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'd7b31fb3ec2ad470f8a1d03672c6a569ccd9e8ffc71a2bdf154b64fc04374d8d'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.19.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 '28e7981c04c8264b1e955b2c6c7de4562350d6b75cc8592d199276a1eba85f49'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.19.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '3608eaef4db0a6ef22919d2dc8a523a6472c852e1f311e7a82cc000b3cf7b3de'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
