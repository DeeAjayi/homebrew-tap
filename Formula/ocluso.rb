class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.5.0/ocluso_0.5.0_darwin_arm64.tar.gz"
      sha256 "efdbe85250af795ada1d5f1c7f9dcd26fdf8804adbd9fc13bcc3cf6d083e400d"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.5.0/ocluso_0.5.0_darwin_amd64.tar.gz"
      sha256 "022cb0858755445403159383d16b124d78a5bf8f7fa46899c3de718ae71446d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.5.0/ocluso_0.5.0_linux_arm64.tar.gz"
      sha256 "debc7df4dd52a4b29ee792e11083ebb8d2184dc00af91bb32ed8bb31ff6763e8"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.5.0/ocluso_0.5.0_linux_amd64.tar.gz"
      sha256 "21da7bba3129c64a3ef124e0079571a13618cc6e47446e10e725b66baeeaee1c"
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
