cask "ocluso-app" do
  version "0.11.0"
  sha256 "ee054178e930b11e3eda8f23e5440e1dba74df142e52b942b053e5c4ee42c30a"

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
