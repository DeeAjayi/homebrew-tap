class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.12.0/ocluso_0.12.0_darwin_arm64.tar.gz"
      sha256 "86a39006976ef8f10e8cd6bc0020ca16e682e4c2d285b6721ea15324fd78e9f7"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.12.0/ocluso_0.12.0_darwin_amd64.tar.gz"
      sha256 "5f98a8705e1931eb688d656c639eec717333fd85253c29ca6ba45039d9e51910"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.12.0/ocluso_0.12.0_linux_arm64.tar.gz"
      sha256 "1de777ea22816786bbaefed80242a494667a3add62a542ca6a276acb04c447b6"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.12.0/ocluso_0.12.0_linux_amd64.tar.gz"
      sha256 "586553deb2c253ba6f7cfb943dfa05088e7ad48579ca7d5ce113f962b7d6beff"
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
