class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.20.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.20.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 '9a380957097989df67ecaa214db30ca600b55b79d228fc6ca63a876dcf056ff4'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.20.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 '5212432e07d1557d1521683104fa8e6844b65dcf29057af43dc8ad2fdf743f5a'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.20.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 'cf0dfd22230d063a1a4ac57a8961a8543ceb2c45604f6beb66acea88cdbe61e6'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.20.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '59085d99a9b0739a880dad9e8f29fbbc129dd6306623907d20d68e808658391f'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
