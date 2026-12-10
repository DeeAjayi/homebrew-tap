class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.13.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.2/ocluso_0.13.2_darwin_arm64.tar.gz"
      sha256 "62896117b1d793444b81dd9ef1e18f64efafc6043d64d142fdcbed8d0359a52c"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.2/ocluso_0.13.2_darwin_amd64.tar.gz"
      sha256 "76c0b3d0c2aa7ff12fe978a28384b154d8f546c87a6505620547d3bc7702c814"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.2/ocluso_0.13.2_linux_arm64.tar.gz"
      sha256 "afc98d6052b1b817e458ab33cec6c5fc91210157c76b276579670b780eb07de3"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.2/ocluso_0.13.2_linux_amd64.tar.gz"
      sha256 "6ee11968492b42e4e4f093d58fe1299846176d6154b701b75c29f666618def1d"
    end
  end

  def install
    bin.install "ocluso"
    libexec.install "ocluso-touch-id" if OS.mac?
    man1.install "ocluso.1"
    generate_completions_from_executable(bin/"ocluso", "completion")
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
