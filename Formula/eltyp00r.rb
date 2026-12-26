class Eltyp00r < Formula
  desc "Terminal typing trainer with adaptive difficulty and AI coaching"
  homepage "https://github.com/alkautsarf/eltyp00r"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/alkautsarf/eltyp00r/releases/download/v0.8.0/eltyp00r-v0.8.0-darwin-arm64.tar.gz"
      sha256 "75ba70c2a60fa58aedc50974d6b035b544609a44813a37c8726908068b0f1050"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alkautsarf/eltyp00r/releases/download/v0.8.0/eltyp00r-v0.8.0-linux-x64.tar.gz"
      sha256 "656efcf1295894aa6265bc38a246d5175706163a3ec9e6151693ff580951149d"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "eltyp00r-darwin-arm64" => "eltyp00r"
    elsif OS.linux? && Hardware::CPU.intel?
      bin.install "eltyp00r-linux-x64" => "eltyp00r"
    end
  end

  test do
    assert_predicate bin/"eltyp00r", :executable?
  end
end
