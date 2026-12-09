# frozen_string_literal: true

# Written by scripts/update-cask.sh in frankhommers/f3code; changes here are overwritten.
cask "f3-code" do
  arch arm: "arm64", intel: "x64"

  version "0.1.15-preview.20261209.11,f3-0.1.15-11"
  sha256 arm:   "70a93c95bb22eeafe1212aebe77709400ccd66740a8592db5144790ff7c4d409",
         intel: "1e737a6a6b21954be8cd214afd68c266de36e83b6134161d414e4bc5e55e116b"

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
