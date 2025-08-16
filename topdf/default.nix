{ mkDerivation, base, directory, filepath, lib
, optparse-applicative, process, tasty, tasty-hunit
}:
mkDerivation {
  pname = "topdf";
  version = "0.1.0.0";
  src = ./.;
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [
    base directory filepath optparse-applicative process
  ];
  executableHaskellDepends = [
    base directory filepath optparse-applicative process
  ];
  testHaskellDepends = [
    base directory filepath optparse-applicative process tasty
    tasty-hunit
  ];
  license = "unknown";
  mainProgram = "topdf";
}
