cask "cloud-optimizer" do
  version "1.2.0"
  sha256 "02cffc3ec26951f3e0b5ea28ea73aa8f1481a187e96f5e6d12a16dee7ccdbd8c"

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
