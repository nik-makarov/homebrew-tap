cask "ssh-tunnel-manager" do
  version "1.0.1"
  sha256 "1f011d03b80bed83da5db7f6e0b1446d048baf7e79ca59412846330829fddb3e"

  url "https://github.com/nik-makarov/ssh-tunnel-manager-for-macos/releases/download/v#{version}/ssh-tunnel-manager-#{version}.tar.gz"
  name "SSH Tunnel Manager"
  desc "Manage SSH port forwards from the menu bar"
  homepage "https://github.com/nik-makarov/ssh-tunnel-manager-for-macos"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ssh-tunnel-manager-#{version}/dist/SSH Tunnel Manager.app"

  preflight_steps do
    run "/usr/bin/make",
        args:  ["bundle", "APP_VERSION=#{version}",
                'SWIFT_BUILD_ARGS=-c release --disable-sandbox --scratch-path "{{temp}}/build"'],
        chdir: "ssh-tunnel-manager-#{version}"
  end
end
