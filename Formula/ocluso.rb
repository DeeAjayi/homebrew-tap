class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.13.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.1/ocluso_0.13.1_darwin_arm64.tar.gz"
      sha256 "d62a6baa5c4b70937d1de9ae26f27881a887cb009892b3fffd7827bb10506e24"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.1/ocluso_0.13.1_darwin_amd64.tar.gz"
      sha256 "ef3ba2ee9db105c8a646ff9599370cab85b54f8721b34fabe368268cb56c3ef0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.1/ocluso_0.13.1_linux_arm64.tar.gz"
      sha256 "f6735f064cc1e8e48dbee98ba5da4efb5fed097affdf579a474febbcaadd1fa7"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.13.1/ocluso_0.13.1_linux_amd64.tar.gz"
      sha256 "203fbd35a573288230dbafc5184177a2275594b755dcaabb4b1273ab4fb7f847"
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
