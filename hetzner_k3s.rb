class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.28.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.28.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 '901796b43a2700bd94251a0ba75c9953081e19d4f2342b4fdc172d2d63a503cd'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.28.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'dc0d5e05091f52b075cc494141c8dd252c75ff660df2bb9555a929979b15f7a1'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.28.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 '823817e26fdfd849c7e8160a3f2b75bdde3c1cbcbd54c07ad10233cb3e53fd40'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.28.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 'b27d30d7504a8c7a4a721ba1897e7c6be38e8e3fa3030da70268e4f6ea6e77b2'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
