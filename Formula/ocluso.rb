class Ocluso < Formula
  desc "Keep API tokens in the OS keychain; let commands and AI agents use, not read, them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.1.0/ocluso_0.1.0_darwin_arm64.tar.gz"
      sha256 "8ee3fc7ba74ac9622c3d9e56b70373b6c0e6c65515425ea789e6e314c241b064"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.1.0/ocluso_0.1.0_darwin_amd64.tar.gz"
      sha256 "04d5fe43e657e7458d362432f1d25a67ab65f5f11699ef39636cbd7653f58f01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.1.0/ocluso_0.1.0_linux_arm64.tar.gz"
      sha256 "66994f9c514c764714d1d084a4d94a0b0eafd6bc4a0cf027520587735e7a791f"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.1.0/ocluso_0.1.0_linux_amd64.tar.gz"
      sha256 "508eebab4bbd53e226f3df79815a3f03ba100bafde50f8cc187539d57643a887"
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
