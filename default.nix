{
  inputsOverrides ? { },
}:
let 
  follows = inputs: { 
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
  };

  outputs = inputs: 
    inputs.flake-parts.lib.mkFlake { inherit inputs; } { 
      imports = [ 
        (inputs.import-tree ./modules)
      ]; 
    };
in
import ./with-inputs.nix [ follows inputsOverrides ] outputs