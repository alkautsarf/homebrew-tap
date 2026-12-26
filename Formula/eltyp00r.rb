class Eltyp00r < Formula
  desc "Terminal typing trainer with adaptive difficulty and AI coaching"
  homepage "https://github.com/alkautsarf/eltyp00r"
  version "0.8.1"

  on_macos do
    on_arm do
      url "https://github.com/alkautsarf/eltyp00r/releases/download/v0.8.1/eltyp00r-v0.8.1-darwin-arm64.tar.gz"
      sha256 "27e73516d8bb66ef86198589fcab9ce6519442ed34171a85788d10f9b49cc404"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/alkautsarf/eltyp00r/releases/download/v0.8.1/eltyp00r-v0.8.1-linux-x64.tar.gz"
      sha256 "63f17044f95ece072e59009df00e4cdbfaeffb25b7749de8bb4c22ce1456a603"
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
