class Callvault < Formula
  desc "Searchable, diarized, auto-backed-up archive for iPhone call recordings"
  homepage "https://github.com/levontumanyan/callvault"
  url "https://github.com/levontumanyan/callvault/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2662d26908d56f963b467ce3adb602f898c0c99ab7063729ef9c0e4bfb520f51"
  license "MIT"

  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/callvault"
  end

  def caveats
    <<~EOS
      Grant Full Disk Access to your terminal app in:
        System Settings > Privacy & Security > Full Disk Access
      then restart your terminal before running `callvault`.
    EOS
  end

  test do
    assert_match "callvault", shell_output("#{bin}/callvault --help")
  end
end
