# To learn more about Nix to configure your environment, see:
# https://firebase.google.com/docs/studio/customize-workspace
{ pkgs, ... }:
{
  # Which nixpkgs channel to use.
  channel = "stable-24.05";

  # Use https://search.nixos.org/packages to find packages.
  packages = [
    pkgs.go
    pkgs.python311
    pkgs.python311Packages.pip
    pkgs.nodejs_20
    pkgs.nodePackages.nodemon
  ];

  # Set environment variables in the workspace.
  env = { };

  idx = {
    # Search for extensions at https://open-vsx.org/ using "publisher.id".
    extensions = [
      # "vscodevim.vim"
    ];

    # Enable previews.
    previews = {
      enable = true;
      previews = {
        # web = {
        #   # Run "npm run dev" with PORT set to the workspace preview port.
        #   command = [ "npm" "run" "dev" ];
        #   manager = "web";
        #   env = {
        #     PORT = "$PORT";
        #   };
        # };
      };
    };

    # Workspace lifecycle hooks.
    workspace = {
      onCreate = {
        # Install JavaScript dependencies when the workspace is created.
        # npm-install = "npm install";
      };

      onStart = {
        # Start a development watcher when the workspace starts.
        # watch-backend = "npm run watch-backend";
      };
    };
  };
}
