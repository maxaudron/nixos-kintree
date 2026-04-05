[![git mirror](https://img.shields.io/badge/git-repo-cba6f7?logo=git&link=https%3A%2F%2Fgit.vapor.systems%2Fnixos-kintree.git)](https://git.vapor.systems/nixos-kintree.git)
[![github mirror](https://img.shields.io/badge/github-repo-blue?logo=github&link=https%3A%2F%2Fgithub.com%2Fmaxaudron%2Fnixos-kintree)](https://github.com/maxaudron/nixos-kintree)
[![gitlab mirror](https://img.shields.io/badge/gitlab-repo-orange?logo=github&link=https%3A%2F%2Fgitlab.com%2Fcocainefarm%2Fnixos-kintree)](https://gitlab.com/cocainefarm/nixos-kintree)

# nixos-kintree

Nix flake for [Ki-nTree](https://github.com/sparkmicro/Ki-nTree) - automated part creation for KiCad and InvenTree.

## Usage

Run directly:
```bash
nix run gitlab:cocainefarm/nixos-kintree
```

As overlay:
```nix
{
  inputs.kintree.url = "gitlab:cocainefarm/nixos-kintree";

  outputs = { nixpkgs, kintree, ... }: {
    nixosConfigurations.host = nixpkgs.lib.nixosSystem {
      modules = [{
        nixpkgs.overlays = [ kintree.overlays.default ];
        environment.systemPackages = [ pkgs.kintree ];
      }];
    };
  };
}
```

## Outputs

- `overlays.default` - adds `kintree`, `flet-client`, `kintreePackages.*`
- `packages.<system>.{kintree,flet-client,...}` - all packages
- `apps.<system>.default` - runs kintree

## Notes

- Pins flet to 0.24.1 (required for `UserControl` API)
- Includes patched flet-client binary with libmpv.so.2→1 compatibility shim
- Based on nixpkgs 25.11

