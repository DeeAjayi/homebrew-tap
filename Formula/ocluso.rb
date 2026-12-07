class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.0/ocluso_0.3.0_darwin_arm64.tar.gz"
      sha256 "f5725f4d4fd187d231a69ecfab779a70a48bc55fb785313cc68c3c547806a29e"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.0/ocluso_0.3.0_darwin_amd64.tar.gz"
      sha256 "5edcc7e2a85667e08d0e6114cf563f93919b4a9425f86c9de1d101363528bf13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.0/ocluso_0.3.0_linux_arm64.tar.gz"
      sha256 "704bb80f0dc21e34b362dc3edb57fae19b3d02938cb4ea54bc2449ae9675aaf2"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.3.0/ocluso_0.3.0_linux_amd64.tar.gz"
      sha256 "643a5c7dd3703af41f3de63e8d77f6f670b3d9f8b1445e4ed752c641333dc27d"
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
