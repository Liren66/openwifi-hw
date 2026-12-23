# Headless Vivado 2022.2 build script for OmniCore SDR OpenWiFi

# Generate all 6 OpenWiFi IPs and recreate openwifi_omnicore_sdr project
source ../ip_repo_gen.tcl

# Run synthesis
reset_run synth_1
launch_runs synth_1 -jobs 8
wait_on_run synth_1
set synth_status [get_property STATUS [get_runs synth_1]]
set synth_progress [get_property PROGRESS [get_runs synth_1]]
puts "SYNTH_1 STATUS=$synth_status PROGRESS=$synth_progress"
if {$synth_progress ne "100%" || [string first "Complete" $synth_status] < 0} {
  error "synth_1 failed: $synth_status ($synth_progress)"
}

# Run implementation through bitstream generation
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1
set impl_status [get_property STATUS [get_runs impl_1]]
set impl_progress [get_property PROGRESS [get_runs impl_1]]
puts "IMPL_1 STATUS=$impl_status PROGRESS=$impl_progress"
if {$impl_progress ne "100%" || [string first "Complete" $impl_status] < 0} {
  error "impl_1 failed: $impl_status ($impl_progress)"
}

# Generate timing and utilization reports
open_run impl_1
report_timing_summary -delay_type min_max -report_unconstrained -check_timing_verbose -max_paths 10 -input_pins -routable_nets -file ./openwifi_omnicore_sdr/timing_summary.rpt
report_utilization -file ./openwifi_omnicore_sdr/utilization.rpt

# Export fixed hardware platform including bitstream
write_hw_platform -fixed -include_bit -force ./openwifi_omnicore_sdr/system_top.xsa
puts "BUILD_DONE: ./openwifi_omnicore_sdr/system_top.xsa"
exit
