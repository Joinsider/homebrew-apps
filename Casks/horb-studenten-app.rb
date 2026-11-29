cask "horb-studenten-app" do
  version "3.0.7"
  sha256 "23076815ae34f822b36516487291116dcd1a409305373fdc9096c003d54f33fd"

  # Up to 3.0.7 the release asset was dhbw-student-app-v<version>.dmg and the app inside was
  # DHBW-Horb.app. The update workflow rewrites both lines to the new names with the first
  # release that carries them; until then they point at what 3.0.7 actually shipped.
  url "https://github.com/Joinsider/dhbw/releases/download/v#{version}/dhbw-student-app-v#{version}.dmg"
  name "Horb Studenten App"
  desc "Timetable and Dualis grades for students in Horb"
  homepage "https://github.com/Joinsider/dhbw"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "DHBW-Horb.app"

  # The app is sandboxed, so everything it writes lives in its container. The dhbw-next paths
  # are what the earlier Compose build left behind.
  zap trash: [
    "~/Library/Application Support/dhbw-next",
    "~/Library/Containers/de.fampopprol.dhbw",
    "~/Library/Preferences/com.dhbw.next.plist",
  ]
end
