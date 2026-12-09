# frozen_string_literal: true

cask "git-auto-sync" do
  version "1.1.1"

  on_arm do
    sha256 "d1e2cfe44d7ee54967de0d62a5d6cd522255c57d593f249aee8b58c1abf2444a"

    url "https://github.com/frankhommers/git-auto-sync/releases/download/v#{version}/GitAutoSync-v#{version}-osx-arm64.dmg"
  end
  on_intel do
    sha256 "125d34307f2031304d64e8c8c5510cf307c8742a34953581c0b410fe0e644d77"

    url "https://github.com/frankhommers/git-auto-sync/releases/download/v#{version}/GitAutoSync-v#{version}-osx-x64.dmg"
  end

  name "Git Auto Sync"
  desc "Cross-platform Git repository auto-sync with GUI and daemon"
  homepage "https://github.com/frankhommers/git-auto-sync"

  app "Git Auto Sync.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{appdir}}/Git Auto Sync.app"],
        sudo:         false,
        must_succeed: true
  end

  zap trash: [
    "~/.config/git-auto-sync",
    "~/Library/LaunchAgents/com.gitautosync.daemon.plist",
  ]
end
