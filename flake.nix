{
  description = "Dendritic Config";

  outputs = { self, ... }:
    let
      tackInputs = (import ./.tack);
      inputs = tackInputs // { inherit self; };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } 
    (inputs.import-tree ./modules);
}