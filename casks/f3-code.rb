# frozen_string_literal: true

# Written by scripts/update-cask.sh in frankhommers/f3code; changes here are overwritten.
cask "f3-code" do
  arch arm: "arm64", intel: "x64"

  version "0.1.16-preview.20261214.23,f3-0.1.16-23"
  sha256 arm:   "3ac9380683c8df04f24e904eecd94d5767e6ddd35e172b01c6039e4c02e90084",
         intel: "fe0083cd86d4bb65637f99d9170a12362a4ce1c1c5c8ae65b03df466f0a92589"

  url "https://github.com/frankhommers/f3code/releases/download/#{version.csv.second}/F3-Code-mac-#{arch}.zip"
  name "F3 Code"
  desc "T3 Code with a few patches on top"
  homepage "https://github.com/frankhommers/f3code"

  livecheck do
    url :url
    strategy :github_latest
  end

  # F3 Code updates itself from its GitHub releases.
  auto_updates true
  depends_on macos: :monterey

  app "F3 Code.app"

  # The app is not notarized; without this macOS calls the download damaged. Runs on the
  # unpacked app before it moves to the Applications folder.
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "F3 Code.app"],
        chdir:          ".",
        writable_paths: ["F3 Code.app"]
  end

  # Chats and settings belong to T3 Code (~/.t3 and its app folder), so zap removes nothing.
end
