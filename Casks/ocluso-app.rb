cask "ocluso-app" do
  version "0.13.0"
  sha256 "a93ac23778f755160367ca14d2b809121a3199343623b18a928bf2e51c8306bd"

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
