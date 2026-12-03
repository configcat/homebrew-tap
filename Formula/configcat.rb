class Configcat < Formula
  desc "The ConfigCat Command Line Interface allows you to interact with the ConfigCat Management API via the command line. It supports most functionality found on the ConfigCat Dashboard. You can manage ConfigCat resources like Feature Flags, Targeting / Percentage rules, Products, Configs, Environments, and more."
  homepage "https://configcat.com"
  version "2.8.0"
  license "MIT"
  
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/configcat/cli/releases/download/v2.8.0/configcat-cli_2.8.0_osx-x64.tar.gz"
    sha256 "02de9d3b8c5fb90b79d464de852570f8e39e2d348cacaf4f0ea00a5f95ed0841"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/configcat/cli/releases/download/v2.8.0/configcat-cli_2.8.0_osx-arm64.tar.gz"
    sha256 "c5ce56fa8fc207c3298341dc6a822ac30cb060928151d051f955b3108125ef32"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/configcat/cli/releases/download/v2.8.0/configcat-cli_2.8.0_linux-x64.tar.gz"
    sha256 "68d262257d3e27eb7046e56e9b2bd950d6612e83ee825ba6ced16064a124706a"
  end
  
  def install
    bin.install "configcat"
  end

  test do
    assert_match "2.8.0", shell_output("#{bin}/configcat --version")
  end
end
