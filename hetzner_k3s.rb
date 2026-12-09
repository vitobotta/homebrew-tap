class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.24.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.24.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 'ee1ab7828eb5f347e5c8c6312059cc53c766efbd62b8b8a34eb7d1688a4d7cea'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.24.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'd19107c065aff1d89e8ec9dfad74e6628e38100c69294753a4c909e1e37f5fc7'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.24.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 '61684ed84a4bdd216af445ff1fad1ad9568ce26b7151ef6d3a66319226543267'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.24.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '04d9c323421914b43474779fb4127ba0a5a4da219232016302301a3cefd31d9b'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
