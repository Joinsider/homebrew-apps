cask "horb-studenten-app" do
  version "3.1.0"
  sha256 "e63fde630838b8bf0f01a0d84b9d46dc168cb749189e0f69fc72f5d3302b62c0"

  # Up to 3.0.7 the release asset was dhbw-student-app-v<version>.dmg and the app inside was
  # DHBW-Horb.app. The update workflow rewrites both lines to the new names with the first
  # release that carries them; until then they point at what 3.0.7 actually shipped.
  url "https://github.com/Joinsider/dhbw/releases/download/v#{version}/horb-studenten-app-v#{version}.dmg"
  name "Horb Studenten App"
  desc "Timetable and Dualis grades for students in Horb"
  homepage "https://github.com/Joinsider/dhbw"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Horb Studenten App.app"

  # The app is sandboxed, so everything it writes lives in its container. The dhbw-next paths
  # are what the earlier Compose build left behind.
  zap trash: [
    "~/Library/Application Support/dhbw-next",
    "~/Library/Containers/de.fampopprol.dhbw",
    "~/Library/Preferences/com.dhbw.next.plist",
  ]
end
