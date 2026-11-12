# SPDX-FileCopyrightText: (C) 2025-2026 Temple University <kleinweb@temple.edu>
# SPDX-License-Identifier: GPL-3.0-or-later
let
  mkKinstaHost = user: port: {
    inherit user port;
    hostname = "35.236.219.140";
  };
  mkKinstaHost' = user: port: {
    inherit user port;
    hostname = "150.230.168.77";
  };
  mkKinstaHost2 = user: port: {
    inherit user port;
    hostname = "34.162.230.19";
  };
  mkKinstaHost2' = user: port: {
    inherit user port;
    hostname = "129.80.57.27";
  };
  mkKinstaHost3 = user: port: {
    inherit user port;
    hostname = "129.80.57.27";
  };
  mkKinstaHost3' = user: port: {
    inherit user port;
    hostname = "129.158.227.201";
  };
  mkKinstaHost4' = user: port: {
    inherit user port;
    hostname = "64.181.221.117";
  };
  mkKinstaHost5' = user: port: {
    inherit user port;
    hostname = "150.230.168.77";
  };
in
{
  programs.ssh.settings = {
    "isprsite-production" = mkKinstaHost "isprsite" 24919;
    "isprsite-staging" = mkKinstaHost' "isprsite" 54877;

    "kleinforms-production" = mkKinstaHost "kleinforms" 49032;
    "kleinforms-staging" = mkKinstaHost "kleinforms" 30014;

    "kleinglobal-production" = mkKinstaHost2' "kleinglobal" 35940;
    "kleinglobal-staging" = mkKinstaHost2' "kleinglobal" 22981;

    "kleinsites-production" = mkKinstaHost "kleinsites" 60160;
    "kleinsites-preprod" = mkKinstaHost "kleinsites" 13106;
    "kleinsites-staging" = mkKinstaHost3' "kleinsites" 18383;

    "logancenter-production" = mkKinstaHost "logancenter" 32428;
    "logancenter-staging" = mkKinstaHost3' "logancenter" 40797;

    "phillyn-production" = mkKinstaHost "phillyn" 17385;
    "phillyn-staging" = mkKinstaHost "phillyn" 47991;

    "ijtelepresence-production" = mkKinstaHost "ijtelepresence" 30098;

    "telepresence-production" = mkKinstaHost "telepresence" 22359;
    "telepresence-staging" = mkKinstaHost "telepresence" 16142;

    "templenews-production" = mkKinstaHost "templenews" 44769;
    "templenews-staging" = mkKinstaHost5' "templenews" 59430;

    "templetv-production" = mkKinstaHost3' "templetv" 32486;
    "templetv-staging" = mkKinstaHost2' "templetv" 63318;

    "whipradio-production" = mkKinstaHost "whipradio" 19001;
    "whipradio-staging" = mkKinstaHost2' "whipradio" 46336;

    "seesaw-production" = mkKinstaHost4' "seesaw" 41157;
  };
}
