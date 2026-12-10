{
  appimageTools,
  fetchurl,
  makeDesktopItem,
}:
let
  pname = "helium";
  version = "0.23.1.1";
  src = fetchurl {
    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
    sha256 = "c278b105f170841402546022cd4c135d7cb17ec6df2e12bda2570771fc0cb0b6";
  };
  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "Helium";
    exec = "helium %U";
    icon = "helium";
    categories = ["Network" "WebBrowser"];
  };
in
  appimageTools.wrapType2 {
    inherit pname version src;
    extraInstallCommands = ''
      mkdir -p "$out/share/applications"
      ln -s ${desktopItem}/share/applications/helium.desktop "$out/share/applications/helium.desktop"

      install -Dm644 ${appimageTools.extract {inherit pname version src;}}/.DirIcon \
        "$out/share/icons/hicolor/256x256/apps/helium.png"
    '';
  }
