# frozen_string_literal: true

cask "hermes-desktop" do
  version "1.0.0.1"

  on_arm do
    sha256 "f06fba2f9d4b6a87a59be48e7b50dae66c678733e2f6a9d4b676e6ef77619348"

    url "https://github.com/frankhommers/hermes-desktop-builds/releases/download/v#{version}/Hermes-#{version}-darwin-arm64-adhoc.zip"
  end
  on_intel do
    sha256 "97b3d0400a07fbbb05c6ca350c005219c206f5a6b55433f1ccf4aeee8c22847b"

    url "https://github.com/frankhommers/hermes-desktop-builds/releases/download/v#{version}/Hermes-#{version}-darwin-x64-adhoc.zip"
  end

  name "Hermes Desktop"
  desc "Standalone Hermes Electron Desktop for remote backends"
  homepage "https://github.com/frankhommers/hermes-desktop-builds"

  depends_on macos: :monterey

  app "Hermes.app"

  caveats <<~EOS
    Ad-hoc signed community build; no Developer ID or Apple notarization.
    Gatekeeper remains enabled; app-specific approval may be required.
    First start connects to an existing Hermes server; local installation UI is hidden.
    An existing local Hermes runtime may be discovered and started by upstream.
    Review existing installations before launching if local startup must be avoided.
    No Python agent is installed by this cask.
    The first upgrade from before 0.17.2.1 must run with:
      brew upgrade --cask frankhommers/tap/hermes-desktop
    This build can apply later Desktop updates in-app through Homebrew.
    Remote backends are never updated by the Desktop updater.
  EOS
end
