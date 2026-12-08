class Callvault < Formula
  desc "Searchable, diarized, auto-backed-up archive for iPhone call recordings"
  homepage "https://github.com/levontumanyan/callvault"
  url "https://github.com/levontumanyan/callvault/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "67490ef9d8461ccf059210349031e4f7bd68ea62149a12a04b5deb4ac211ec34"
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
