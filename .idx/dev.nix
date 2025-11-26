{ pkgs, ... }: {
  channel = "stable-24.05";
  packages = [
    pkgs.nodejs_20
    pkgs.postgresql
    pkgs.flutter
  ];
  env = {};
  idx = {
    extensions = [
      "dbaeumer.vscode-eslint"
      "dart-code.flutter"
      "google.gemini-cli-vscode-ide-companion"
    ];
    previews = {
      enable = true;
      previews = {
        web = {
          command = ["bash" "-c" "cd backend && npm start"];
          manager = "web";
        };
      };
    };
    workspace = {
      onCreate = {
        npm-install = "cd backend && npm install";
        init-db = ''
          mkdir -p .idx/postgresql
          if [ ! -f ".idx/postgresql/PG_VERSION" ]; then
            initdb -D .idx/postgresql
            pg_ctl -D .idx/postgresql -l logfile start
            sleep 5
            createuser -s freezone_user
            createdb -O freezone_user freezone_db
            psql -c "ALTER USER freezone_user WITH PASSWORD '''freezone_password''';" freezone_db
            pg_ctl -D .idx/postgresql stop
          fi
        '';
        default.openFiles = [ ".idx/dev.nix" "README.md" ];
      };
      onStart = {
        start-db = "pg_ctl -D .idx/postgresql -l logfile start";
        start-backend = "cd backend && npm start";
      };
    };
  };
}
