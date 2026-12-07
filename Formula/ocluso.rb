class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.6.0/ocluso_0.6.0_darwin_arm64.tar.gz"
      sha256 "168ad61427d1d79ef21a91c8c5fd383ebb34a50209ef6b1584793f0e049818cc"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.6.0/ocluso_0.6.0_darwin_amd64.tar.gz"
      sha256 "e9d0c5db4fbd2a8a5d1d1ab1e37feed97b4e19008de1784fe3ae1897bdaf7de7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.6.0/ocluso_0.6.0_linux_arm64.tar.gz"
      sha256 "d7496412080cc837407ffc701f3fefcbebb5fc7ac73bb63f9e167631ce2cc666"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.6.0/ocluso_0.6.0_linux_amd64.tar.gz"
      sha256 "7f69e544368c60bcd03b60745cb334c1ba85a6ac43e96a2a7c11117af82c7528"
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
