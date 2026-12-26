cask "termira" do
  version "1.7.0"
  sha256 "393b365361c6d07a99baf10a826d79617e9ce77585b645c39341e0375ff8dcc6"

  url "https://github.com/ITchrisDEB/termira/releases/download/v#{version}/Termira-#{version}.dmg"
  name "Termira"
  desc "Tiling terminal emulator written in Rust"
  homepage "https://github.com/ITchrisDEB/termira"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Termira.app"

  caveats <<~EOS
    Termira.app is not signed nor notarized by Apple. On first launch macOS refuses to open it;
    allow it in System Settings > Privacy & Security, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Termira.app"
  EOS
end
