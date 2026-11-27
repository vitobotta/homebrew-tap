class HetznerK3s < Formula
  desc 'This is a CLI tool to quickly create and manage Kubernetes clusters in Hetzner Cloud using the lightweight Kubernetes distribution k3s from Rancher.'
  homepage 'https://github.com/vitobotta/hetzner-k3s'
  version '2.18.1'
  license 'MIT'

  depends_on "libevent"
  depends_on "bdw-gc"
  depends_on "libyaml"
  depends_on "pcre2"
  depends_on "gmp"
  depends_on "openssl"

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.1/hetzner-k3s-macos-arm64', using: :curl
      sha256 '315f674e2b333ab2c67fe458f50da7cdaf093c6d269dbb339158e7d571235223'

      def install
        bin.install 'hetzner-k3s-macos-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.1/hetzner-k3s-macos-amd64', using: :curl
      sha256 '87c67fded13a1cd1b37884f5886941e91ae1f41f1bddd4c05def6d5f1c076f8a'

      def install
        bin.install 'hetzner-k3s-macos-amd64' => 'hetzner-k3s'
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.1/hetzner-k3s-linux-arm64', using: :curl
      sha256 '8a22af40c5e4518c4a1e18b4533bb2bc13677784f3e6997f7131825cc3616ba0'

      def install
        bin.install 'hetzner-k3s-linux-arm64' => 'hetzner-k3s'
      end
    end
    if Hardware::CPU.intel?
      url 'https://github.com/vitobotta/hetzner-k3s/releases/download/v2.18.1/hetzner-k3s-linux-amd64', using: :curl
      sha256 '12dad7e767db0b95b4338f67b289ba3eda0b8cf548d251840e38d72e27114c41'

      def install
        bin.install 'hetzner-k3s-linux-amd64' => 'hetzner-k3s'
      end
    end
  end
end
