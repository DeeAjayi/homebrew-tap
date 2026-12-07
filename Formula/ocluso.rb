class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.1/ocluso_0.3.1_darwin_arm64.tar.gz"
      sha256 "d3a050a54aebc34dab1fbf356c9c880e92058bb46fdf67c11560cc6534cb9d95"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.1/ocluso_0.3.1_darwin_amd64.tar.gz"
      sha256 "6cefb27669e286e03f136f09d7fdcc093e37a2e0b4571bd0c8b44ad781b71263"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.1/ocluso_0.3.1_linux_arm64.tar.gz"
      sha256 "2d66bda44cc5a5ccdc39b26227ee441d6923ddc7bcb3ee08443225d95ba95bc5"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.1/ocluso_0.3.1_linux_amd64.tar.gz"
      sha256 "836ab229da6eb773e955689681055b3da610875e1ab942152eafdb71b6f531cd"
    end
  end

  def install
    bin.install "ocluso"
  end

  def caveats
    <<~EOS
      Set everything up (it shows the plan first):
        ocluso
      Before uninstalling, undo that with this; it lists what still needs ocluso:
        ocluso teardown
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ocluso version")
  end
end
