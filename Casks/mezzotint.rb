cask "mezzotint" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "20494f2171c2a047ca927b7a1e9b75016dedfd1d286b5453e555f2e3b84e151d",
         intel: "8068c553c6b5fe153680270c2f792e6a30d353df571291ad232cd58e1757d638"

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
        "~/Library/Application Support/mezzotint/data-dir",
        "~/Library/Application Support/mezzotint/desktop.json",
        "~/Library/Caches/mezzotint",
        "~/Library/LaunchAgents/app.mezzotint.login.plist",
        "~/Library/Saved Application State/io.github.TerrorSquad.Mezzotint.savedState",
      ],
      rmdir: "~/Library/Application Support/mezzotint"

  caveats <<~EOS
    Mezzotint isn't signed by Apple, so macOS blocks it the first time. Open it once, then in
    System Settings > Privacy & Security click Open Anyway. Or run:
      xattr -dr com.apple.quarantine /Applications/Mezzotint.app
  EOS
end
