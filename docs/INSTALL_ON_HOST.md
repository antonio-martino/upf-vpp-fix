
# VPP-UPF Native Installation

Tested and validated on Ubuntu Bionic arch amd64.

## Download OAI UPF (VPP-UPF) source code

```bash
$ git clone https://gitlab.eurecom.fr/oai/cn5g/oai-cn5g-upf-vpp.git

$ cd oai-cn5g-upf-vpp

$ git checkout develop
```

## Install VPP-UPF

### Install VPP-UPF software dependencies

```bash
$ cd oai-cn5g-upf-vpp/
/oai-cn5g-upf-vpp$ cd ./build/scripts
/oai-cn5g-upf-vpp/build/scripts$ ./build_vpp_upf -I -f
```

### Build VPP-UPF 

```bash
/oai-cn5g-upf-vpp/build/scripts$ ./build_vpp_upf -c -V 
```

### Wipe VPP source
```bash
/oai-cn5g-upf-vpp/build/scripts$ ./build_vpp_upf -w
```
