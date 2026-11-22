class Configcat < Formula
  desc "The ConfigCat Command Line Interface allows you to interact with the ConfigCat Management API via the command line. It supports most functionality found on the ConfigCat Dashboard. You can manage ConfigCat resources like Feature Flags, Targeting / Percentage rules, Products, Configs, Environments, and more."
  homepage "https://configcat.com"
  version "2.7.0"
  license "MIT"
  
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/configcat/cli/releases/download/v2.7.0/configcat-cli_2.7.0_osx-x64.tar.gz"
    sha256 "07dc050a2b38fd8636c69a4f0a3728a23ab7108f61301db50734b1a81b3976dc"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/configcat/cli/releases/download/v2.7.0/configcat-cli_2.7.0_osx-arm64.tar.gz"
    sha256 "41f30a76e0b9aaadfb0c4fca27fe07f279ffd766e2c7a57f3fbf2150ac1ea40b"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/configcat/cli/releases/download/v2.7.0/configcat-cli_2.7.0_linux-x64.tar.gz"
    sha256 "875646d135636d19c35d215d2a52da72327ac4309338c1d85a51aecd1b3e4f9c"
  end
  
  def install
    bin.install "configcat"
  end

  test do
    assert_match "2.7.0", shell_output("#{bin}/configcat --version")
  end
end
