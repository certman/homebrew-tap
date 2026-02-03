# typed: false
# frozen_string_literal: true

class Certman < Formula
  desc "Create and manage your own Certificate Authority for internal HTTPS - simply, securely, and under your control."
  homepage "https://certman.app"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-darwin-arm64"
      sha256 "04df5d37b375173c9a1cb12f85355c0b231f0e4d844c91fe725576e453faa468"

      def install
        bin.install "certman-darwin-arm64" => "certman"
      end
    end

    on_intel do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-darwin-x64"
      sha256 "ef5b2bade2245f2fd4829bb0ea4fc635230639b6f946401e9ef9bc7c26d55dea"

      def install
        bin.install "certman-darwin-x64" => "certman"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-linux-arm64"
      sha256 "f640aa64e766ce2f5cda59e8fe54eacd062197e0af292934a4c4ba68546b60c0"

      def install
        bin.install "certman-linux-arm64" => "certman"
      end
    end

    on_intel do
      url "https://github.com/certman/certman-cli/releases/download/v#{version}/certman-linux-x64"
      sha256 "b6666fc35b6d651b08708f29a3451fc2945f5096b9dd6f833831ebac6c919906"

      def install
        bin.install "certman-linux-x64" => "certman"
      end
    end
  end

  test do
    assert_match "certman", shell_output("#{bin}/certman --help")
  end
end
