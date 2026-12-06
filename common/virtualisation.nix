{
  config,
  pkgs,
  inputs,
  ...
}:

let
  NixVirt = inputs.NixVirt;
in
{

  imports = [ NixVirt.nixosModules.default ];

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
      vhostUserPackages = [ pkgs.virtiofsd ];
    };
  };

  virtualisation.spiceUSBRedirection.enable = true;
  programs.virt-manager.enable = true;

  users.users.jesse.extraGroups = [ "libvirtd" ];

  virtualisation.libvirt.enable = true;
  virtualisation.libvirt.connections."qemu:///system".pools = [
    {
      active = true;
      definition = NixVirt.lib.pool.writeXML {
        name = "default";
        uuid = "7b9638de-5041-43ca-9160-cde5b5f9dfce";
        type = "dir";
        target.path = "/home/jesse/VirtualMachines/Volumes";
      };
    }
    {
      active = true;
      definition = NixVirt.lib.pool.writeXML {
        name = "isos";
        uuid = "b213b633-1b95-4429-8575-341c76622f91";
        type = "dir";
        target.path = "/home/jesse/VirtualMachines/ISOs";
      };
    }
  ];

  systemd.tmpfiles.rules = [
    "d /home/jesse/VirtualMachines 0755 jesse users -"
    "d /home/jesse/VirtualMachines/ISOs 0755 jesse users -"
    "d /home/jesse/VirtualMachines/Volumes 0755 jesse users -"
  ];

  environment.systemPackages = with pkgs; [
    virt-viewer
  ];

}
