# upf-vpp-fix

Unofficial fork of OAI UPF-VPP, not affiliated with OpenAirInterface.
Research and testing only.

- Upstream: https://gitlab.eurecom.fr/oai/cn5g/oai-cn5g-upf-vpp
- Original README: [README.upstream.md](README.upstream.md)
- Base: branch develop, commit 863d2bf71d8445fe17318fff1cfae050d887d339 (estimated from the image build date)

## Why this fork
During the image build, `gtp_ext_hdr.patch` (GTP-U extension header)
was rejected because of a whitespace mismatch.

## Differences from upstream

| File | Upstream | This fork |
|---|---|---|
| `scripts/apply_vpp_patches.sh` | `patch -p1 -N` | `patch -l -p1 -N` (ignores whitespace differences) |
| `scripts/patches/gtp_ext_hdr.patch` | `GTPU_QFI 6` | `GTPU_QFI 1` |
| `docker/Dockerfile.upf-vpp.ubuntu` | no check | build fails if the patch is not applied |
| `docker/Dockerfile.publish`, `licenses/` | not present | adds license files to the image |

## Build from source

    git clone -b fix https://github.com/antonio-martino/upf-vpp-fix.git
    cd upf-vpp-fix
    docker build -t upf-vpp-fix:qfi1-src -f docker/Dockerfile.upf-vpp.ubuntu .

The build downloads external sources and packages, so results may
differ over time.

## Docker image

    docker pull antoniomartino22/upf-vpp-fix:qfi1-src

Built from this repository.

## Credits & Licenses
See [NOTICE.md](NOTICE.md), [MODIFICATIONS.md](MODIFICATIONS.md) and [licenses/](licenses/).
