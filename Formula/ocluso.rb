class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.9.0/ocluso_0.9.0_darwin_arm64.tar.gz"
      sha256 "960282f3794f7c6983e43f30fcedae96a2ea1d32b798387c8c9a9d7106737841"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.9.0/ocluso_0.9.0_darwin_amd64.tar.gz"
      sha256 "10c86cda58813e9f890a716afa32cf1492cedc2f5c4413e36c16d103a8febd52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.9.0/ocluso_0.9.0_linux_arm64.tar.gz"
      sha256 "84cede929e2e3662df7706d51dafd7af2c0cf9731fdb388f9327b87b37a2e859"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.9.0/ocluso_0.9.0_linux_amd64.tar.gz"
      sha256 "591c76f7e7195f21afce795a14b338b554c7db1b0c33691307547aad013432c6"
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
