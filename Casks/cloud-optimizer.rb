cask "cloud-optimizer" do
  version "1.1.1"
  sha256 "787101399b03878c8d6af3c0434f7d939e9cc7a12a86509ca6715f451d02bfdd"

  url "https://github.com/xiskg/cloud-optimizer/releases/download/v#{version}/CloudOptimizer_v#{version}.zip"
  name "Cloud Optimizer"
  desc "Reduce Wi-Fi latency for cloud gaming by suspending rapportd and AWDL"
  homepage "https://github.com/xiskg/cloud-optimizer"

  app "CloudOptimizer.app"

  caveats <<~EOS
    As this app is not signed with an Apple Developer certificate, you might see a "corrupted" error.
    To fix this, run the following command after installation:

      xattr -d com.apple.quarantine /Applications/CloudOptimizer.app
  EOS
end
