Vagrant.configure("2") do |config|
  config.vm.box = "bento/ubuntu-24.04"
  config.vm.box_version = "202508.03.0"

  config.vm.synced_folder ".", "/vagrant", type: "rsync",
    rsync__exclude: [".vagrant/"]

  config.vm.provider "libvirt" do |libvirt|
    libvirt.uri = "qemu:///system"
    libvirt.cpus = 2
    libvirt.memory = 4096
  end

  config.vm.provision "shell", inline: <<~SHELL
    set -eu
    export DEBIAN_FRONTEND=noninteractive
    apt-get update
    apt-get install -y autoconf automake build-essential ca-certificates cmake git libio-socket-ssl-perl libtool ninja-build
    perl -MIO::Socket::SSL::Utils -e 1
  SHELL
end
