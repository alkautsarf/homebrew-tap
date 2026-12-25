class Kura < Formula
  desc "EVM terminal wallet"
  homepage "https://github.com/alkautsarf/kura"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alkautsarf/kura/releases/download/v0.2.5/kura-v0.2.5-darwin-arm64.tar.gz"
      sha256 "3bb6016f49e191b95dfc138dbe9fce4718bb69226ef8f18ed113418930061d4d"

      def install
        bin.install "kura-darwin-arm64" => "kura"
        bin.install "kura-signer"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alkautsarf/kura/releases/download/v0.2.5/kura-v0.2.5-linux-x64.tar.gz"
      sha256 "c9b7040a718c497b91f9f527f84d136e166491bc4076984aae02599a9ad9fe5c"

      def install
        bin.install "kura-linux-x64" => "kura"
      end
    end
  end

  service do
    run [opt_bin/"kura", "daemon"]
    keep_alive true
    log_path var/"log/kura.log"
    error_log_path var/"log/kura.log"
  end

  def caveats
    <<~EOS
      Run the kura daemon as a background service so it auto-restarts on every upgrade:
        brew services start kura

      If you currently launch `kura daemon` manually, kill it first:
        pkill -f "kura daemon"

      Once enrolled, every `brew upgrade kura` triggers a daemon restart automatically.
      Logs at #{var}/log/kura.log.
    EOS
  end

  def post_install
    # Restart the daemon if it is enrolled under brew services. Homebrew
    # 6.0.22+ uses the sh.brew label, older versions homebrew.mxcl. Ask launchd
    # directly instead of looking for the plist: post_install runs with a
    # temporary HOME, so Dir.home is not the user's home here.
    return unless OS.mac?

    %w[sh.brew.kura homebrew.mxcl.kura].each do |label|
      break if quiet_system "/bin/launchctl", "kickstart", "-k", "gui/#{Process.uid}/#{label}"
    end
  end

  test do
    assert_match "kura #{version}", shell_output("#{bin}/kura --version")
  end
end
