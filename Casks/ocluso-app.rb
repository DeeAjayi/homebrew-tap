cask "ocluso-app" do
  version "0.12.0"
  sha256 "91a67ee3963d35f3f13ad1a20bf707190d1a0b72cd1de688d7be16f7ffb0ff31"

  url "https://github.com/DeeAjayi/ocluso/releases/download/v#{version}/Ocluso.zip"
  name "Ocluso"
  desc "Menu bar app that keeps API keys out of files, chats and logs"
  homepage "https://deeajayi.github.io/ocluso/"

  depends_on formula: "deeajayi/tap/ocluso"
  depends_on macos: :sonoma

  app "Ocluso.app"

  # ~/.config/ocluso is left alone: it lists the keys in your keychain.
  # Run ocluso teardown before you uninstall.
end
