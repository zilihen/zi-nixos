root := justfile_dir()
host := `hostname`

# flakeless command 
build host=host *flags: 
    nh os build {{ flags }} --file {{ root }}/default.nix nixosConfigurations.{{ host }} --use-substitutes

test host=host *flags: 
    nh os test {{ flags }} --file {{ root }}/default.nix nixosConfigurations.{{ host }} --use-substitutes

switch host=host *flags: 
    nh os switch {{ flags }} --file {{ root }}/default.nix nixosConfigurations.{{ host }} --use-substitutes

# flake command
build-flake host=host *flags: 
    nh os build {{ flags }} {{ root }} -H {{ host }} --use-substitutes
    
test-flake host=host *flags: 
    nh os test {{ flags }} {{ root }} -H {{ host }} --use-substitutes

switch-flake host=host *flags: 
    nh os switch {{ flags }} {{ root }} -H {{ host }} --use-substitutes

clean: 
    nh clean all

update *flags: 
    tack update {{ flags }}
