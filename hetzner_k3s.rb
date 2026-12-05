class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.21.0'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.21.0/hetzner-k3s-macos-arm64', using: :curl
      sha256 'f95b34311b99044f75e92e4fcf7f186060f66e2a9892968027c0d8350a704484'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.21.0/hetzner-k3s-macos-amd64', using: :curl
      sha256 'a2de7e53987edf125dafeab1a11815a17a3a57add755e56fb22bcacced07cf66'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.21.0/hetzner-k3s-linux-arm64', using: :curl
      sha256 'e1047cf3ddddc64c976d18ce22f78bc175875506e20f2c75ffc54c17b8ca05cf'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.21.0/hetzner-k3s-linux-amd64', using: :curl
      sha256 '065a6d27484a8bf520a4d62685bc7c824489caa54e481cb45e2375100884f5b9'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
