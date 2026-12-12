class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.27.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.27.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 '182e99acc85ad1fa592640350cb18ae1edd9967e086a5a1f241b33440726b02e'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.27.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'a6434a3d74e438cfc9c54d97cd9f8e5eba4801c8544455a5468e42145079ac91'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.27.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 'd721240b74cded9418753a974c4c3322249280f9ed0de54e991b60c3d2334f2a'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.27.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '464439dd1ffa08f6dee165dd94128db86011ed5539cbe82496682fa784734f2a'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
