# typed: false
# frozen_string_literal: true

class Certman < Formula
  desc "Create and manage your own Certificate Authority for internal HTTPS - simply, securely, and under your control."
  homepage "https://certman.app"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-darwin-arm64.tar.gz"
      sha256 "a48be40d8164f50bf589f2cf927dee8d3db3e88b1b256ba4ed26621e6cd78250"

      def install
        bin.install "certman-darwin-arm64" => "certman"
      end
    end

    on_intel do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-darwin-amd64.tar.gz"
      sha256 "fc73732dbef20ecb29e1743b8bb120178607f0b32cb730438283a7fda5cee418"

      def install
        bin.install "certman-darwin-amd64" => "certman"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-linux-arm64.tar.gz"
      sha256 "556687f8d5877ee327531010b2682f946d9df2a6fd5180a25228f64f1c8c3619"

      def install
        bin.install "certman-linux-arm64" => "certman"
      end
    end

    on_intel do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-linux-amd64.tar.gz"
      sha256 "30c6b66d5ee1694753e5029ab77d4d79ddc1e6650152cbb2464de410ba4b5096"

      def install
        bin.install "certman-linux-amd64" => "certman"
      end
    end
  end

  test do
    assert_match "certman", shell_output("#{bin}/certman --help")
  end
end
