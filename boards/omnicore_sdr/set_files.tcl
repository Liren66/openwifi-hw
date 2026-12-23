# OmniCore SDR OpenWiFi board files and directories

set files [list \
 [file normalize "${origin_dir}/../../adi-hdl/library/common/ad_iobuf.v"] \
 [file normalize "${origin_dir}/src/system_wrapper.v"] \
 [file normalize "${origin_dir}/src/system.bd"] \
 [file normalize "${origin_dir}/src/system_top.v"] \
]

set files_xdc [list \
 [file normalize "$origin_dir/src/omnicore_sdr_constr.xdc"] \
 [file normalize "$origin_dir/src/system.xdc"] \
]

set ip_repos [list \
 [file normalize "$origin_dir/../../adi-hdl/library"] \
 [file normalize "$origin_dir/ip_repo/"] \
]

set board_part_repos []
