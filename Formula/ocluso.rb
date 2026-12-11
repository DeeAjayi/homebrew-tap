class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.14.0/ocluso_0.14.0_darwin_arm64.tar.gz"
      sha256 "7dafe110a63277df37e15503e5c278ae66a7ad6ff4856140a3cff45dd4edca93"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.14.0/ocluso_0.14.0_darwin_amd64.tar.gz"
      sha256 "f2217bbc3cc20f27c80e0cad883366bd26c0446fe85644f6a67ce98a4a374ee6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.14.0/ocluso_0.14.0_linux_arm64.tar.gz"
      sha256 "5b4c0b1606b0960c5a334cbb635ec7a9682f9f2db67df69110d501715a1b5c5b"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.14.0/ocluso_0.14.0_linux_amd64.tar.gz"
      sha256 "abff0f711af6c54af1d91a4f1a3e2756a761ada3d9e1e8d1c3124cc5e8a64759"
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
