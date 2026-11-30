{
  flake.modules.homeManager.games =
    { pkgs, ... }:
    let
      trivo =
        let
          pname = "trivo";
          version = "1.0.10";

          src = pkgs.fetchurl {
            url = "https://baixar.trivo.app.br/desktop/v${version}/Trivo-${version}-linux-x86_64.AppImage";
            # https://baixar.trivo.app.br/desktop/v1.0.10/SHA256SUMS.txt
            sha256 = "9da60fc9f73a4d4b680f428b026111067c25640e0a6b7ae56161f03e13c3a075";
          };

          contents = pkgs.appimageTools.extract { inherit pname version src; };
        in
        pkgs.appimageTools.wrapType2 {
          inherit pname version src;

          extraInstallCommands = ''
            install -Dm444 ${contents}/*.desktop -t $out/share/applications

            sed -i -E 's|^Exec=[^ ]+|Exec=${pname}|' $out/share/applications/*.desktop

            if [ -d ${contents}/usr/share/icons ]; then
              mkdir -p $out/share
              cp -r --no-preserve=mode ${contents}/usr/share/icons $out/share/icons
            else
              install -Dm444 ${contents}/*.png $out/share/pixmaps/${pname}.png
            fi
          '';
        };
    in
    {
      dotfiles.packages = [ trivo ];
    };
}
