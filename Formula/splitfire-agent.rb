# frozen_string_literal: true

# Written by the release workflow of SplitFireAI/splitfire-agent.
class SplitfireAgent < Formula
  desc 'Music assistant that speaks the Agent Client Protocol'
  homepage 'https://github.com/SplitFireAI/splitfire-agent'
  version '1.5.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.5.0/splitfire-agent-darwin-arm64.tar.gz'
      sha256 '7767dd28385fb35e03faf7f0745804d18cf3237b2c895ba4988d02d770bcff2c'
    end
    on_intel do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.5.0/splitfire-agent-darwin-x64.tar.gz'
      sha256 '33cb3c41d7e98db63690be1c634c04b548b4c7aee7aed355b64345ef2b491ae4'
    end
  end

  on_linux do
    on_arm do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.5.0/splitfire-agent-linux-arm64.tar.gz'
      sha256 '17db0e740e4052cb51e81a804cfc5de373648367493542cab8c4faedeea765bc'
    end
    on_intel do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.5.0/splitfire-agent-linux-x64.tar.gz'
      sha256 '1fd1c42ff38e8a6b09db6e18ab7918ef85c1b7e8d66356f25e86430bde060ac6'
    end
  end

  def install
    bin.install 'splitfire-agent'
  end

  test do
    system "#{bin}/splitfire-agent", '--version'
  end
end
