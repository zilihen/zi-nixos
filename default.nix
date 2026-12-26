{
  inputsOverrides ? { },
}:
let 
  follows = inputs: { 
    # add overrides here
    # e.g. den.inputs.nixpkgs = "den-nixpkgs"; where den-nixpkgs is defined in tack pins.toml called [inputs.den-nixpkgs]
  };

  outputs = inputs: 
    inputs.flake-parts.lib.mkFlake { inherit inputs; } { 
      imports = [ 
        (inputs.import-tree ./modules)
      ]; 
    };
in
import ./with-inputs.nix [ follows inputsOverrides ] outputs