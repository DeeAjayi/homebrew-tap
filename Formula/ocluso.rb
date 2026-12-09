class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.10.0/ocluso_0.10.0_darwin_arm64.tar.gz"
      sha256 "ba11ea5dcfa33328f5cd3bd7c09d1288832b0c95c269876ec599a7483f46f709"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.10.0/ocluso_0.10.0_darwin_amd64.tar.gz"
      sha256 "0a0a2c8199e37aaf6adcc21a380b584335394405e97cf65eaa1990e497dc5379"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.10.0/ocluso_0.10.0_linux_arm64.tar.gz"
      sha256 "7bc2477518e58348933c786e7b3b8d48601dd316eafb8c87f5bc50688a9c09fc"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.10.0/ocluso_0.10.0_linux_amd64.tar.gz"
      sha256 "d5561bad60310a3362804362272cbeed738720d1b79180e3267584c49043bbff"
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
