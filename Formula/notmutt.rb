# notmutt (cgo): the full client, GPL-3.0. Links brew's libnotmuch
# (>= 0.40, for notmuch_threads_status) and still shells out to the
# notmuch CLI for database.path resolution. The Apache-clean CLI
# variant ships as notmutt-cli (notmutt-cli.rb).
class Notmutt < Formula
  desc "Async terminal email client built on notmuch (cgo backend)"
  homepage "https://github.com/fishman/notmutt"
  url "https://github.com/fishman/notmutt/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "681bb0882294842a7df1a969d43a7043767adcc921dbdab7a0a7750ff83efa0f"
  license "GPL-3.0"
  head "https://github.com/fishman/notmutt.git"

  depends_on "go" => :build
  depends_on "notmuch"

  def install
    ENV["CGO_CFLAGS"] = "-I#{Formula["notmuch"].opt_include}"
    ENV["CGO_LDFLAGS"] = "-L#{Formula["notmuch"].opt_lib}"
    cd "src" do
      system "go", "build", "-tags", "lua mcp crm", "-o", bin/"notmutt", "."
    end
  end

  test do
    # the client is a TUI; headless subcommands need a configured mail
    # root, so the smoke test is a clean nonzero exit (never a terminal).
    output = shell_output("#{bin}/notmutt poll 2>&1", 1)
    assert_match(/config|notmuch|poll/i, output)
  end
end
