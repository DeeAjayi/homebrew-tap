class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.8.0/ocluso_0.8.0_darwin_arm64.tar.gz"
      sha256 "c6170e76c4fdc7d38518c2be54a526198584110487f42ef5d12a4c5c31195054"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.8.0/ocluso_0.8.0_darwin_amd64.tar.gz"
      sha256 "da2b5ad763fb912897ec9e7c5def0fca26d884fbd5845fb615fd944b3003905a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.8.0/ocluso_0.8.0_linux_arm64.tar.gz"
      sha256 "5d61f704d9b842909c648353cd761d4ed49db7df8a8fed208951f9b1c71c949e"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.8.0/ocluso_0.8.0_linux_amd64.tar.gz"
      sha256 "42005c83d02bdac47900c19b71a1f589de22e187e76128a5d6323203d3c3dc1c"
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
