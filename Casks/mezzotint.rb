cask "mezzotint" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "ad51826322a9aa7380a266c8763234c4337aece463429b75cc1fe2e8772a20cb",
         intel: "86216164a975d1d8ea1f82694c8885120e7c7f0a211d90cd97fa03983f2e30b2"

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
