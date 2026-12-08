{ inputs, ... }: {
  flake.modules.nixos.rex = {
    imports = [ inputs.rex.nixosModules.default ];
    services.rex.loginServer = {
      enable = true;
      accounts.shaver.principals = [ "tailscale:mike.shaver@gmail.com" ];
      tailscaleServe.enable = true;
    };
    users.users.shaver.extraGroups = [ "rex" ];
  };
}
