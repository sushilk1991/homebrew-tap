# Render with scripts/homebrew-formula.sh; copy to homebrew-tap/Formula/baton.rb.
class Baton < Formula
  desc "Queue heavy jobs from agents and terminals on one machine"
  homepage "https://github.com/sushilk1991/baton"
  license "Apache-2.0"

  # Each host uses its cgo-free release archive and exact manifest digest.
  on_macos do
    on_arm do
      url "https://github.com/sushilk1991/baton/releases/download/v0.1.3/baton_darwin_arm64.tar.gz"
      sha256 "d5b7fc3ee7c4e9331f011df35597c3db3718ae43b42f6fe1d3b25482c83c9b2d"
    end
    on_intel do
      url "https://github.com/sushilk1991/baton/releases/download/v0.1.3/baton_darwin_amd64.tar.gz"
      sha256 "0f4a79e17eed639e507b75915f2e60f2e724f3ca8078ef42d4eacf4ea89cea6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sushilk1991/baton/releases/download/v0.1.3/baton_linux_arm64.tar.gz"
      sha256 "5995ad383e44565b992b9f0ba707b489fb8f9b6e7a4f0ec88f9a40771d99bc6c"
    end
    on_intel do
      url "https://github.com/sushilk1991/baton/releases/download/v0.1.3/baton_linux_amd64.tar.gz"
      sha256 "6bd6d9aa1a76b51b19a43819b337a40bf17b1b603d5f79418ad446bb9c97a183"
    end
  end

  # Install one binary; the formula never modifies agent or shell settings.
  def install
    bin.install "baton"
  end

  # Use private test paths and real command execution without pressure admission.
  test do
    ENV.keys.grep(/^XDG_/).each { |key| ENV[key] = (testpath/key).to_s }
    ENV["HOME"] = testpath.to_s
    ENV["USERPROFILE"] = testpath.to_s
    %w[XDG_CONFIG_HOME XDG_CACHE_HOME XDG_DATA_HOME XDG_STATE_HOME
       XDG_RUNTIME_DIR XDG_CONFIG_DIRS XDG_DATA_DIRS].each do |key|
      ENV[key] = (testpath/key).to_s
    end
    ENV["BATON"] = "off"
    assert_match "Usage: baton", shell_output("#{bin}/baton help")
    assert_equal "baton-test\n", shell_output("#{bin}/baton run -- /bin/echo baton-test")
  end
end
