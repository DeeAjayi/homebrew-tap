class Ocluso < Formula
  desc "Keeps API keys out of files, chats and logs; commands and AI agents can use them"
  homepage "https://deeajayi.github.io/ocluso/"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.0/ocluso_0.4.0_darwin_arm64.tar.gz"
      sha256 "7d2e4b598492d1ff8c9dd1120540f76548417933fea581d858df3c178eefe9d0"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.0/ocluso_0.4.0_darwin_amd64.tar.gz"
      sha256 "f360b0f20d47036c7449e9f5685ba487778c89677322609d0ed2405fe5bac02e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.0/ocluso_0.4.0_linux_arm64.tar.gz"
      sha256 "e088902e307cd553e32acd95d6fa42300d58b2500bbaa35b70570ed46595fa21"
    end
    on_intel do
      url "https://github.com/DeeAjayi/ocluso/releases/download/v0.4.0/ocluso_0.4.0_linux_amd64.tar.gz"
      sha256 "cd2cbe24a6e5144f59053286df41155cafc8f9ee8e6aa9406a00c6d9e3a67cda"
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
