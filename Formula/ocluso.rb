class Ocluso < Formula
  desc "Keep API tokens in the OS keychain; let commands and AI agents use, not read, them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.2.0/ocluso_0.2.0_darwin_arm64.tar.gz"
      sha256 "fc639f69031bc17a6e8a495a50714330026317d36aa911763034bdae1ac11945"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.2.0/ocluso_0.2.0_darwin_amd64.tar.gz"
      sha256 "1485ed2976084bc7c326be9136d45f64b0f257c4ba26594076587f070a5eaf32"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.2.0/ocluso_0.2.0_linux_arm64.tar.gz"
      sha256 "ce01153ddad4ff577746509e26fa71a5252415eaa3dd7cd814f5e96613b9feba"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.2.0/ocluso_0.2.0_linux_amd64.tar.gz"
      sha256 "4411f9b2f9e9c2c7a7b94d149e8d9cb9be0cd8bb821b02cfe88d2548c03b9bd3"
    end
  end

  def install
    bin.install "ocluso"
  end

  def caveats
    <<~EOS
      Set everything up (it shows the plan first):
        ocluso start
      Before uninstalling, undo that with:
        ocluso teardown
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ocluso version")
  end
end
