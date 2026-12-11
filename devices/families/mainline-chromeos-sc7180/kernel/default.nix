{ mobile-nixos
, linux_6_12
, python3
, ...
}:

(mobile-nixos.kernel-builder {
  version = linux_6_12.version;
  configfile = ./config.aarch64;

  src = linux_6_12.src;

  patches = [];

  isModular = true;
  isCompressed = false;
}).overrideAttrs (old: {
  # Provide python3 to the build sandbox so modern 6.12 scripts can run
  nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ python3 ];
})
