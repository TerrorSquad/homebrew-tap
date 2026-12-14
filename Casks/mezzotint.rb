cask "mezzotint" do
  version "0.11.0"
  sha256 "42f74f99d1065191ec823b4fdfbecfe4a610e3ae4e77cedbf81a52936d396e35"

  url "https://github.com/TerrorSquad/mezzotint/releases/download/v#{version}/Mezzotint-#{version}-macos-aarch64.zip"
  name "Mezzotint"
  desc "Browse, view and download image galleries"
  homepage "https://github.com/TerrorSquad/mezzotint"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Info.plist asks for macOS 11 (install.rs), older than any Homebrew supports: no minimum to state
  depends_on arch: :arm64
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
