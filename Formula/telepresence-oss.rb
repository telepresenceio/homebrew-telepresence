# This script is generated automatically by the release automation code in the
# Telepresence repository:
class TelepresenceOss < Formula
  desc "Local dev environment attached to a remote Kubernetes cluster"
  homepage "https://telepresence.io"
  version "2.34.1"

  BASE_URL = "https://github.com/telepresenceio/telepresence/releases/download"
  ARCH = Hardware::CPU.arm? ? "arm64" : "amd64"
  OPERATING_SYSTEM = OS.mac? ? "darwin" : "linux"
  PACKAGE_NAME = "telepresence-#{OPERATING_SYSTEM}-#{ARCH}"

  url "#{BASE_URL}/v#{version}/#{PACKAGE_NAME}"

  sha256 "1181a7bebe56d651a064af1cff2048d31a733e4d31457ebaaa1a61f5bb65bd71" if OS.mac? && Hardware::CPU.intel?
  sha256 "d5c1c22065d7ea189b3d2b4016aeea5f6a45daa597672c4708e31bb415b06933" if OS.mac? && Hardware::CPU.arm?
  sha256 "e5b893bda2387a654e0658400483744b064e3bdd80d8053ca6034511945a3868" if OS.linux? && Hardware::CPU.intel?
  sha256 "54462fde066cff7faaeb14c170a18a82210cd7763baab044ed7ad0c6f5b0455c" if OS.linux? && Hardware::CPU.arm?

  conflicts_with "telepresence"

  def install
      bin.install "#{PACKAGE_NAME}" => "telepresence"
  end

  test do
      system "#{bin}/telepresence", "--help"
  end
end
