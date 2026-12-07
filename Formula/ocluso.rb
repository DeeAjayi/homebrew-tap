class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.7.0/ocluso_0.7.0_darwin_arm64.tar.gz"
      sha256 "9b2a76b6e7357b4c7a9926c79b7e71b9c4681852a216544e42e387faf27a955c"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.7.0/ocluso_0.7.0_darwin_amd64.tar.gz"
      sha256 "9ac3426c03787c05f33dc2430019d206b0a6eb8063580fd8d36a03fb5395a349"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.7.0/ocluso_0.7.0_linux_arm64.tar.gz"
      sha256 "c8c89433463b46db21a18688094d25ede4607c1adbaca39028ea0d969cfcf1a3"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.7.0/ocluso_0.7.0_linux_amd64.tar.gz"
      sha256 "9c852793c8c98734e66c0046a00e7b554072755fd8a0d26fea0fafb6746130a9"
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
