# Modifications
Unofficial derivative of oai-cn5g-upf-vpp (branch develop, commit 863d2bf71d8445fe17318fff1cfae050d887d339,
estimated from the image build date). Modified by Antonio Martino, 2026.

- scripts/apply_vpp_patches.sh: patches applied with patch -l
- scripts/patches/gtp_ext_hdr.patch: GTPU_QFI changed from 6 to 1
- docker/Dockerfile.upf-vpp.ubuntu: build fails if the patch is not applied; license files added
