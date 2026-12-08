class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.23.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.23.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 '1ab4a42366815db1395682b171662f5a549dcc117ff2ffe38f6389b5acf096f1'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.23.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'b6c1fcf0e411de353f0af328982e64ef00a6d2aba4a6bc0a98a20aba5cdabdf7'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.23.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 '1272718f258e23022c050c9880a0bd05be570ddee75b8890a9692e81f0744e20'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.23.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '2f19a4bd574042070db03abe0c56872a8dbc6f7ba0274eb5840b6e1b6df37a8c'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
