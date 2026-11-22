class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.18.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 'f1de2e368ee3aef98d390f80b54d80da75a32ef705b09f801dc5fbf62e9a05e1'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 '4f0152c9e415c46c59d52c8bbe2070439396ef9ab9e5dcb7865ca37845ec638b'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 'ff483115491eb3f1d177b9f36a5aa68fa443b7d30e336fd91ce1612ca2796737'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 'cd010b6cc0850b112779b30700d468ecd62b1bf57fa4f9da171baa894b78d5fe'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
