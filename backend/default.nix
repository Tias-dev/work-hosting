{
  stdenv,
  pkgs,
  userver
}:
stdenv.mkDerivation {
  pname = "backend";
  version = "1.0.0";
  src = ./.;
  buildInputs = with pkgs; [
    cmake
    zeromq
    cppzmq
    userver
  ];
  cmakeFlags = ["-DBUILD_ALL=ON"];
}
