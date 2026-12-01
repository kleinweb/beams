# SPDX-FileCopyrightText: (C) 2025-2026 Temple University <kleinweb@temple.edu>
# SPDX-License-Identifier: GPL-3.0-or-later
let
  mkKinstaHost = user: port: {
    inherit user port;
    hostname = "129.158.227.201";
  };
  mkKinstaHost2 = user: port: {
    inherit user port;
    hostname = "129.80.57.27";
  };
  mkKinstaHost3 = user: port: {
    inherit user port;
    hostname = "150.230.168.77";
  };
  mkKinstaHost4 = user: port: {
    inherit user port;
    hostname = "64.181.221.117";
  };
in
{
  programs.ssh.settings = {
    "ijtelepresence-production" = mkKinstaHost "ijtelepresence" 33192;
    "ijtelepresence-staging" = mkKinstaHost "ijtelepresence" 37693;

    "isprsite-production" = mkKinstaHost "isprsite" 25527;
    "isprsite-staging" = mkKinstaHost3 "isprsite" 54877;

    "kleinforms-production" = mkKinstaHost "kleinforms" 43634;
    "kleinforms-staging" = mkKinstaHost "kleinforms" 21842;

    "kleinglobal-production" = mkKinstaHost2 "kleinglobal" 35940;
    "kleinglobal-staging" = mkKinstaHost2 "kleinglobal" 22981;

    "kleinsites-production" = mkKinstaHost "kleinsites" 45153;
    "kleinsites-staging" = mkKinstaHost "kleinsites" 18383;

    "logancenter-production" = mkKinstaHost "logancenter" 61645;
    "logancenter-staging" = mkKinstaHost "logancenter" 40797;

    "phillyn-production" = mkKinstaHost "phillyn" 26531;
    "phillyn-staging" = mkKinstaHost "phillyn" 12126;

    "seesaw-production" = mkKinstaHost4 "seesaw" 41157;

    "telepresence-production" = mkKinstaHost "telepresence" 50992;
    "telepresence-staging" = mkKinstaHost "telepresence" 40360;

    "templenews-production" = mkKinstaHost "templenews" 41991;
    "templenews-staging" = mkKinstaHost3 "templenews" 59430;

    "templetv-production" = mkKinstaHost2 "templetv" 63318;
    "templetv-staging" = mkKinstaHost2 "templetv" 63318;

    "whipradio-production" = mkKinstaHost "whipradio" 65493;
    "whipradio-staging" = mkKinstaHost2 "whipradio" 46336;
  };
}
