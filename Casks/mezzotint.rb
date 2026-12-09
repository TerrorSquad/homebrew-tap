cask "mezzotint" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "ce30972bfd0781452e16c9512c04b7ba45ad54f722d366bf7966f1e6ccfb4ce8",
         intel: "6184f4257099d9dc1b16f2c497b29dd460d43baa48abaedc8a4ff81c33eb90ca"

  url "https://github.com/TerrorSquad/mezzotint/releases/download/v#{version}/Mezzotint-#{version}-macos-#{arch}.zip"
  name "Mezzotint"
  desc "Browse, view and download image galleries"
  homepage "https://github.com/TerrorSquad/mezzotint"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Info.plist asks for macOS 11 (install.rs), older than any Homebrew supports: no minimum to state
  depends_on :macos

  app "Mezzotint.app"
  binary "#{appdir}/Mezzotint.app/Contents/MacOS/mezzotint"
  binary "#{appdir}/Mezzotint.app/Contents/MacOS/mezzotint-cli"

  # Mezzotint's own files outside the library only: the remembered data folder, desktop.json, the start-at-login
  # agent and the socket folder. Never the library (wherever it is), its key or the keychain.
  zap trash: [
        "~/Library/Application Support/stillroom/data-dir",
        "~/Library/Application Support/stillroom/desktop.json",
        "~/Library/Caches/mezzotint",
        "~/Library/LaunchAgents/app.mezzotint.login.plist",
        "~/Library/Saved Application State/io.github.TerrorSquad.Mezzotint.savedState",
      ],
      rmdir: "~/Library/Application Support/stillroom"

  caveats <<~EOS
    Mezzotint isn't signed by Apple, so macOS blocks it the first time. Open it once, then in
    System Settings > Privacy & Security click Open Anyway. Or run:
      xattr -dr com.apple.quarantine /Applications/Mezzotint.app
  EOS
end
