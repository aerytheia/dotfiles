{
    disko.devices.disk.main = {
        device = "/dev/disk/by-id/nvme-KXG60ZNV512G_NVMe_KIOXIA_512GB_20QF72M0F7HL";
        type = "disk";
        content = {
            type = "gpt";
            partitions = {
                ESP = {
                    type = "EF00";
                    size = "500M";
                    content = {
                        type = "filesystem";
                        format = "vfat";
                        mountpoint = "/boot";
                        mountOptions = [ "umask=0077" ];
                    };
                };
                root = {
                    size = "100%";
                    content = {
                        type = "filesystem";
                        format = "ext4";
                        mountpoint = "/";            
                    };
                };
            };
        };
    };
}