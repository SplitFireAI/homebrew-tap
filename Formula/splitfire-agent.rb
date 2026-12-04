# frozen_string_literal: true

# Written by the release workflow of SplitFireAI/splitfire-agent.
class SplitfireAgent < Formula
  desc 'Music assistant that speaks the Agent Client Protocol'
  homepage 'https://github.com/SplitFireAI/splitfire-agent'
  version '1.4.0'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.4.0/splitfire-agent-darwin-arm64.tar.gz'
      sha256 '187f51e826bbb72b60db2d11fed7f642d21522420795cbded55cb794659672d6'
    end
    on_intel do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.4.0/splitfire-agent-darwin-x64.tar.gz'
      sha256 '78022bbaae16eb5045ee4b5924906e3bb16c2b3101d8457171dfc5b35fcc8381'
    end
  end

  on_linux do
    on_arm do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.4.0/splitfire-agent-linux-arm64.tar.gz'
      sha256 'bb8e8a4f35589bfb9b28f26b7c051bdf6e3d938043413b6ccf23585b6a91e58e'
    end
    on_intel do
      url 'https://github.com/SplitFireAI/splitfire-agent/releases/download/v1.4.0/splitfire-agent-linux-x64.tar.gz'
      sha256 'dcc4d867a88fcf48e319fd99868ac3559a5d1331c7a29e990dfe94e83d2dc689'
    end
  end

  def install
    bin.install 'splitfire-agent'
  end

  test do
    system "#{bin}/splitfire-agent", '--version'
  end
end
