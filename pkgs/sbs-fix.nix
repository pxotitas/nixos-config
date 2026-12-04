{ stdenv, kernel, kernelModuleMakeFlags, xz }:

stdenv.mkDerivation {
  pname = "sbs-relative-soc";
  version = kernel.version;

  src = kernel.src;
  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ xz ];

  unpackPhase = ''
    tar xf $src --wildcards --strip-components=3 '*/drivers/acpi/sbs.c' '*/drivers/acpi/sbshc.h'
  '';

  patchPhase = ''
    substituteInPlace sbs.c --replace-fail \
      '{0x0e, SMBUS_READ_WORD, offsetof(struct acpi_battery, state_of_charge)}' \
      '{0x0d, SMBUS_READ_WORD, offsetof(struct acpi_battery, state_of_charge)}'
    echo 'obj-m := sbs.o' > Makefile
  '';

  makeFlags = kernelModuleMakeFlags ++ [
    "-C" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "M=$(PWD)"
    "INSTALL_MOD_PATH=${placeholder "out"}"
    "INSTALL_MOD_DIR=updates"
    "DEPMOD=true"
  ];

  buildFlags = [ "modules" ];
  installTargets = [ "modules_install" ];
}
