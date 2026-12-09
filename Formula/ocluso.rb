class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.11.0/ocluso_0.11.0_darwin_arm64.tar.gz"
      sha256 "3e183135a8c21802051f34f11fb5896f7043dec9800abe3776d6fa4c74ec1ee9"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.11.0/ocluso_0.11.0_darwin_amd64.tar.gz"
      sha256 "96bc55a6eca6a71e0748b130de8eb5c3baee63459c1ae65b40364b230a1548e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.11.0/ocluso_0.11.0_linux_arm64.tar.gz"
      sha256 "d1f8254c9d0ea19928cbce90f7921a02fec86867b24d59bc319e9afd35fc4cd7"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.11.0/ocluso_0.11.0_linux_amd64.tar.gz"
      sha256 "acf1315da3432cb4d32f9197f18f9d9d0f41ccb7d8758fdca3ec7a495bb1a962"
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
