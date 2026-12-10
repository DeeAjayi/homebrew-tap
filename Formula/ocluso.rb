class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.0/ocluso_0.13.0_darwin_arm64.tar.gz"
      sha256 "3db8f5b7bdb22c156a6c72299f7f7dc07b8850d13f9d8429810c300c8b07ad25"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.0/ocluso_0.13.0_darwin_amd64.tar.gz"
      sha256 "d6e3bc7c4d93ba674b1ad72981ee1c0900a36698b2d90647d0c71913900f879a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.0/ocluso_0.13.0_linux_arm64.tar.gz"
      sha256 "67c227a0d71625bbf6559dc3ce70d78d4e2d471a2ef4cfa0d95cf547e8732ff8"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.0/ocluso_0.13.0_linux_amd64.tar.gz"
      sha256 "cd59cd6d29e8d71ed4fd56ab2411f6417fb4f54268e6f1aecd54c3439dc19552"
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
