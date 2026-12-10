class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.25.1'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.1/hetzner-k3s-macos-arm64', using: :curl
      sha256 'aaeeba053db7fdcc4c947a2380af48efbc330ae6e503443155678e1a4a2e896c'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.1/hetzner-k3s-macos-amd64', using: :curl
      sha256 '3e680b83aefa9a6b3a3770b40ed53dcdafb7109e72bc8b41b00e52db4f8fdc56'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.1/hetzner-k3s-linux-arm64', using: :curl
      sha256 'b7c36f962b6c40267220fcc493a79f9e1aca0b687da306004e66129b89a7d949'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.25.1/hetzner-k3s-linux-amd64', using: :curl
      sha256 '9ccb49a4ea821f1fe2d2958409d45a4f7975caee2f1ce4327140a630f57c940f'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
