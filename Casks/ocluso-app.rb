cask "ocluso-app" do
  version "0.14.0"
  sha256 "0a71be9845498deda015997f45a7171ae5e2ac34fc453429356fc8ad4f99a774"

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
