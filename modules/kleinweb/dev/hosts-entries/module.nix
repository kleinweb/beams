# SPDX-FileCopyrightText: (C) 2025 Temple University <kleinweb@temple.edu>
# SPDX-License-Identifier: GPL-3.0-or-later

{ config, lib, ... }:
let
  cfg = config.kleinweb.dev.hostsEntries;
in
{
  options = {
    kleinweb.dev.hostsEntries = {
      enable = lib.mkEnableOption "/etc/hosts entries for local development";
    };
  };

  config = lib.mkIf cfg.enable {
    networking.hosts = {
      "127.0.0.1" = [
        "ijtelepresence.ddev.site"
        "isprsite.ddev.site"
        "kleinforms.ddev.site"
        "kleinglobal.ddev.site"
        "kleinsites.ddev.site"
        "logancenter.ddev.site"
        "phillyn.ddev.site"
        "telepresence.ddev.site"

        "templenews.ddev.site"
        "broadandcecil.templenews.ddev.site"
        "chopboom.templenews.ddev.site"
        "longform.templenews.ddev.site"
        "makingitwork.templenews.ddev.site"
        "owlery.templenews.ddev.site"
        "thecherry.templenews.ddev.site"

        "seesaw.ddev.site"
        "pingpong.seesaw.ddev.site"
        "kleinit.seesaw.ddev.site"

        "templetv.ddev.site"
        "whipradio.ddev.site"
      ];
    };
  };
}
