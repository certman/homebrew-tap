# typed: false
# frozen_string_literal: true

class Certman < Formula
  desc "Create and manage your own Certificate Authority for internal HTTPS - simply, securely, and under your control."
  homepage "https://certman.app"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-darwin-arm64.tar.gz"
      sha256 "d4fb85031ab064940c48129f3c670b24e8f0fd849f67a027909f0692f519a4b9"

      def install
        bin.install "certman-darwin-arm64" => "certman"
      end
    end

    on_intel do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-darwin-amd64.tar.gz"
      sha256 "42aaaeba5bc8db8f97a891c6c908a648627a5f73b0d78f735cf0006e41b6ceb6"

      def install
        bin.install "certman-darwin-amd64" => "certman"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-linux-arm64.tar.gz"
      sha256 "333cf8ca4697c45e2c42d3c538ee30c06d972437e08a706a4fbc7c32cdd484b4"

      def install
        bin.install "certman-linux-arm64" => "certman"
      end
    end

    on_intel do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-linux-amd64.tar.gz"
      sha256 "7de3def0f67b932aa5b90cce323769a9308509ee5c1edd04801ff9117a6a03ac"

      def install
        bin.install "certman-linux-amd64" => "certman"
      end
    end
  end

  test do
    assert_match "certman", shell_output("#{bin}/certman --help")
  end
end
