{
  description = "ZMK development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          uv
          python3
          git
          gh
          jq
          curl
        ];

        shellHook = ''
          export UV_TOOL_DIR="$PWD/.uv-tools"
          export UV_TOOL_BIN_DIR="$PWD/.dev-bin"
          export PATH="$UV_TOOL_BIN_DIR:$PATH"

          if ! command -v zmk >/dev/null 2>&1; then
            echo "Installing ZMK CLI..."
            uv tool install zmk
          fi

          echo "ZMK development environment ready!"
          zmk --version
        '';
      };
    };
}
