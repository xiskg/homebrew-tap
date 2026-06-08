cask "cloud-optimizer" do
  version "1.1.0"
  sha256 "31022c9d4cbe97b74a9ec0861a5a4f338b21e4bf48055318057e06c66e7c4ab9"

  url "https://github.com/xiskg/cloud-optimizer/releases/download/v#{version}/CloudOptimizer_v1.1.0.zip"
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
