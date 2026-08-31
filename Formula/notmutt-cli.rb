# notmutt-cli (CLI backend): pure Go, no libnotmuch link, Apache-2.0.
# The binary shells out to the notmuch CLI for every query and tag op,
# so notmuch is a runtime dependency. The full cgo client ships as
# notmutt (notmutt.rb).
class NotmuttCli < Formula
  desc "Async terminal email client built on notmuch (CLI backend, Apache-clean)"
  homepage "https://github.com/fishman/notmutt"
  url "https://github.com/fishman/notmutt/archive/refs/tags/v0.1.10.tar.gz"
  sha256 "aee247d921bb9e25e15d343060a67b14efac674cdb0085b035388ab30481fc88"
  license "Apache-2.0"
  head "https://github.com/fishman/notmutt.git"

  depends_on "go" => :build
  depends_on "notmuch"

  def install
    cd "src" do
      system "go", "build", "-tags", "lua mcp cli", "-o", bin/"notmutt-cli", "."
    end
  end

  test do
    # the client is a TUI; headless subcommands need a configured mail
    # root, so the smoke test is a clean nonzero exit (never a terminal).
    output = shell_output("#{bin}/notmutt-cli poll 2>&1", 1)
    assert_match(/config|notmuch|poll/i, output)
  end
end
