# 1.  Retrieve the proper code version #

```bash
$ git clone https://gitlab.eurecom.fr/oai/cn5g/oai-cn5g-upf-vpp.git

$ cd oai-cn5g-upf-vpp

$ git checkout vpp-upf
```

# 2. Generic Parameters #

Here in our network configuration, we need to pass the "GIT PROXY" configuration.

*   If you do not need, remove the `--build-arg EURECOM_PROXY=".."` option.
*   If you do need it, change with your proxy value.

# 3. Build vpp-upf source #
## 3.1 On a Docker Ubuntu 18.04 Host ##

```bash
$ docker build --tag vpp-upg:dev \
               --file docker/Dockerfile.ubuntu.18.04.dev \
               --build-arg EURECOM_PROXY="http://proxy.eurecom.fr:8080" . 
```

or 

## 3.1 On a Ubuntu 18.04 Native ##

### Install VPP-UPF software dependencies

```bash
ubuntu@test-upf:~$ cd oai-cn5g-upf-vpp/
ubuntu@test-upf:~/oai-cn5g-upf-vpp$ cd ./build/scripts
ubuntu@test-upf:~/oai-cn5g-upf-vpp/build/scripts$ ./build_vpp_upf -I -f
```

### Build VPP-UPF 
//TO DO

```bash
ubuntu@test-upf:~/oai-cn5g-upf-vpp/build/scripts$ ./build_vpp_upf -c -V -b Debug -j
```
