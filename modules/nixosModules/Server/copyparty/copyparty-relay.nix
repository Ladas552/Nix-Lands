{
  hosts = [ "vps" ];
  config = {
    services.caddy.virtualHosts."public.ladas552.me".extraConfig = ''
      @ok path /public /public/* /.cpr/*
      handle @ok {
        reverse_proxy 100.74.112.27:3210
      }
      handle {
        respond 403
      }
    '';
  };
}
