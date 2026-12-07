class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.1/ocluso_0.4.1_darwin_arm64.tar.gz"
      sha256 "0b27a322c3d0fdb8df47f487d8315b2103476edab1e12d66740cbb8a6bc4dc34"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.1/ocluso_0.4.1_darwin_amd64.tar.gz"
      sha256 "d8e46951c5b36fb7273c52882f358d95a189a0c3adf90cb7023163a3164adfaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.1/ocluso_0.4.1_linux_arm64.tar.gz"
      sha256 "0fc3d5939a7f59cfd06085997d3e8713aaf409743d0ac27be75e7c2e77d946c4"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.1/ocluso_0.4.1_linux_amd64.tar.gz"
      sha256 "23bec326535ce2a57f68561824502a2eb47d88eba4199ba8f19c64efb39ab84d"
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
