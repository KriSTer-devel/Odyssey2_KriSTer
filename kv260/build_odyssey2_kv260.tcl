# Portable KV260 KriSTer build script
# Set KRISTER_TEMPLATE_DIR (Template_KriSTer checkout) and UPSTREAM_CORE_DIR (upstream MiSTer repo)
set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ..]]
set krister_template_dir [expr {[info exists ::env(KRISTER_TEMPLATE_DIR)] ? $::env(KRISTER_TEMPLATE_DIR) : [file normalize [file join $repo_root .. Template_KriSTer]]}]
set upstream_core_dir    [expr {[info exists ::env(UPSTREAM_CORE_DIR)] ? $::env(UPSTREAM_CORE_DIR) : [file normalize [file join $repo_root upstream]]}]

# Auto-generated Vivado 2024.1 KV260 Bitstream Build for MiSTer core: odyssey2
set proj_name "mister_odyssey2_kv260"
set build_dir "$repo_root/vivado"
set part_name "xck26-sfvc784-2LV-c"
file mkdir $build_dir
create_project -force $proj_name $build_dir -part $part_name
catch { set_property board_part xilinx.com:kv260_som:part0:1.4 [current_project] }
set_param general.maxThreads 4
set rtl_files [list \
  "$krister_template_dir/rtl/kv260_clk_rst.sv" \
  "$krister_template_dir/rtl/kv260_hps_io.sv" \
  "$krister_template_dir/rtl/kv260_ddram_axi.sv" \
  "$krister_template_dir/rtl/kv260_sdram_bridge.sv" \
  "$krister_template_dir/rtl/kv260_ascal.sv" \
  "$krister_template_dir/rtl/kv260_gamma_lut.sv" \
  "$krister_template_dir/rtl/kv260_crt_filter.sv" \
  "$krister_template_dir/rtl/kv260_osd_overlay.sv" \
  "$krister_template_dir/rtl/kv260_audio_lpf.sv" \
  "$krister_template_dir/rtl/kv260_sys/altera_mf_components.vhd" \
  "$krister_template_dir/rtl/kv260_sys/mister_compat_shims.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_bridge.sv" \
  "$repo_root/rtl/pll.sv" \
  "$repo_root/rtl/emu_patched.sv" \
  "$repo_root/rtl/kv260_core_emu_adapter.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_mister_sys_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_top.sv" \
  "$krister_template_dir/rtl/kv260_sys/kv260_template_bd_wrapper.v" \
  "$upstream_core_dir/rtl/savestate/ss_map.svh" \
  "$upstream_core_dir/rtl/cart/cart_table.svh" \
  "$upstream_core_dir/rtl/cart/model_table.svh" \
  "$upstream_core_dir/rtl/savestate/ss_layout.svh" \
  "$upstream_core_dir/rtl/savestate/ss_words.svh" \
  "$upstream_core_dir/rtl/common/o2_pkg.sv" \
  "$upstream_core_dir/rtl/cart/cart_pkg.sv" \
  "$upstream_core_dir/rtl/board/parts/parts_pkg.sv" \
  "$upstream_core_dir/rtl/periph/periph_pkg.sv" \
  "$upstream_core_dir/rtl/mcs48/mcs48_pkg.sv" \
  "$upstream_core_dir/rtl/ef934x/ef934x_pkg.sv" \
  "$upstream_core_dir/rtl/i8243/i8243_pkg.sv" \
  "$upstream_core_dir/rtl/z80/z80_pkg.sv" \
  "$upstream_core_dir/rtl/sp0256/sp0256_pkg.sv" \
  "$upstream_core_dir/rtl/i8244/i8244_pkg.sv" \
  "$upstream_core_dir/rtl/common/o2_bram_dp.sv" \
  "$upstream_core_dir/rtl/savestate/ss_reg.sv" \
  "$upstream_core_dir/rtl/savestate/ss_state.sv" \
  "$repo_root/rtl/p13_mcs48.sv" \
  "$repo_root/rtl/p14_i8244_gfx.sv" \
  "$repo_root/rtl/p15_i8244.sv" \
  "$upstream_core_dir/rtl/i8243/i8243.sv" \
  "$upstream_core_dir/rtl/ef934x/ef9340.sv" \
  "$repo_root/rtl/p18_ef9341.sv" \
  "$upstream_core_dir/rtl/z80/z80_core.sv" \
  "$upstream_core_dir/rtl/z80/nsc800.sv" \
  "$repo_root/rtl/p21_spr_rom.sv" \
  "$upstream_core_dir/rtl/sp0256/sp0256_vtm.sv" \
  "$upstream_core_dir/rtl/sp0256/sp0256_ctrl.sv" \
  "$repo_root/rtl/p24_sp0256.sv" \
  "$upstream_core_dir/rtl/board/parts/mcm6810.sv" \
  "$upstream_core_dir/rtl/board/parts/ram2128.sv" \
  "$upstream_core_dir/rtl/board/parts/rom_23xx.sv" \
  "$upstream_core_dir/rtl/board/parts/mk36000.sv" \
  "$upstream_core_dir/rtl/board/parts/tbp24s10.sv" \
  "$upstream_core_dir/rtl/board/parts/tea1002.sv" \
  "$upstream_core_dir/rtl/board/parts/rc_reset.sv" \
  "$upstream_core_dir/rtl/board/parts/loop_break.sv" \
  "$upstream_core_dir/rtl/board/parts/eprom_27xx.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls00.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls02.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls04.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls08.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls20.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls27.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls32.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls74.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls138.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls148.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls151.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls156.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls157.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls175.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls279.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls365.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls368.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls373.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls374.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls393.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_8212.sv" \
  "$repo_root/rtl/p55_board_odyssey2.sv" \
  "$repo_root/rtl/p56_board_g7000.sv" \
  "$repo_root/rtl/p57_board_g7400.sv" \
  "$upstream_core_dir/rtl/cart/cart_std.sv" \
  "$upstream_core_dir/rtl/cart/cart_xrom.sv" \
  "$upstream_core_dir/rtl/cart/cart_rally.sv" \
  "$upstream_core_dir/rtl/cart/cart_3k.sv" \
  "$upstream_core_dir/rtl/cart/cart_test.sv" \
  "$upstream_core_dir/rtl/cart/cart_testpl.sv" \
  "$repo_root/rtl/p64_cart_sid.sv" \
  "$upstream_core_dir/rtl/cart/cart_slot.sv" \
  "$upstream_core_dir/rtl/cart/o2_load.sv" \
  "$upstream_core_dir/rtl/o2_clocks.sv" \
  "$repo_root/rtl/p68_o2_bios.sv" \
  "$upstream_core_dir/rtl/o2_keys.sv" \
  "$repo_root/rtl/p70_voice_board.sv" \
  "$repo_root/rtl/p71_c7010_cart.sv" \
  "$repo_root/rtl/p72_c7010_box.sv" \
  "$repo_root/rtl/p73_c7010.sv" \
  "$upstream_core_dir/rtl/z80/z80.sv" \
  "$upstream_core_dir/rtl/board/parts/tms4416.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls125.sv" \
  "$upstream_core_dir/rtl/board/parts/ttl_74ls132.sv" \
  "$repo_root/rtl/p78_c7420_cpl.sv" \
  "$repo_root/rtl/p79_c7420_panel.sv" \
  "$repo_root/rtl/p80_c7420.sv" \
  "$upstream_core_dir/rtl/periph/c7420/tape_player.sv" \
  "$upstream_core_dir/rtl/av/o2_video.sv" \
  "$upstream_core_dir/rtl/av/o2_audio.sv" \
  "$upstream_core_dir/rtl/savestate/savestate_ui.sv" \
  "$upstream_core_dir/rtl/savestate/ss_park.sv" \
  "$upstream_core_dir/rtl/savestate/ss_ddr.sv" \
  "$upstream_core_dir/rtl/savestate/savestates.sv" \
  "$upstream_core_dir/rtl/savestate/o2_savestate.sv" \
  "$upstream_core_dir/rtl/o2_system.sv" \
  "$upstream_core_dir/rtl/av/auto_crt_ar.sv" \
  "$upstream_core_dir/rtl/av/numstick.sv" \
  "$repo_root/rtl/p92_math.sv" \
]
add_files -norecurse $rtl_files
foreach f [get_files -filter {FILE_TYPE == Verilog && NAME !~ *bd_wrapper.v}] {
  set fh [open $f r]; set ftxt [read $fh]; close $fh
  regsub -all -line {//.*$} $ftxt "" ftxt_nc
  if { ![regexp {\mdo\M} $ftxt_nc] } {
    set_property file_type SystemVerilog $f
  }
}
catch { set_property library altera_mf [get_files *altera_mf_components.vhd] }
catch { set_property is_global_include false [get_files *unit_typedefs.svh] }
set_property include_dirs [list "$repo_root/rtl" "$upstream_core_dir" "$upstream_core_dir/rtl/savestate" "$upstream_core_dir/rtl/cart" "$upstream_core_dir/sys"] [current_fileset]

add_files -fileset constrs_1 -norecurse "$krister_template_dir/vivado/kv260_template.xdc"
update_compile_order -fileset sources_1
create_bd_design "mister_odyssey2_kv260_bd"
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:* zynq_ps]
catch { apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e -config {apply_board_preset "1"} $ps }
set_property -dict [list \
  CONFIG.PSU__DDRC__CWL {12} CONFIG.PSU__FPGA_PL0_ENABLE {1} CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__FPGA_PL1_ENABLE {1} CONFIG.PSU__CRL_APB__PL1_REF_CTRL__FREQMHZ {100} \
  CONFIG.PSU__USE__M_AXI_GP0 {0} CONFIG.PSU__USE__M_AXI_GP1 {0} CONFIG.PSU__USE__M_AXI_GP2 {1} \
  CONFIG.PSU__USE__S_AXI_GP2 {1} CONFIG.PSU__USE__S_AXI_GP3 {1} CONFIG.PSU__USE__S_AXI_GP4 {0} CONFIG.PSU__USE__S_AXI_GP5 {0} \
  CONFIG.PSU__SAXIGP2__DATA_WIDTH {64} CONFIG.PSU__SAXIGP3__DATA_WIDTH {64} \
  CONFIG.PSU__DISPLAYPORT__PERIPHERAL__ENABLE {1} CONFIG.PSU__USE__VIDEO {1} CONFIG.PSU__USE__AUDIO {1} ] $ps
set tmpl [create_bd_cell -type module -reference kv260_template_bd_wrapper template_0]
set rst_ps [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:* rst_ps_100m]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins rst_ps_100m/slowest_sync_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins rst_ps_100m/ext_reset_in]
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins template_0/pl_clk0] [get_bd_pins zynq_ps/maxihpm0_lpd_aclk] [get_bd_pins zynq_ps/saxihp0_fpd_aclk] [get_bd_pins zynq_ps/saxihp1_fpd_aclk]
connect_bd_net [get_bd_pins zynq_ps/pl_clk1] [get_bd_pins template_0/pl_clk1]
connect_bd_net [get_bd_pins template_0/clk_dp_out] [get_bd_pins zynq_ps/dp_video_in_clk]
connect_bd_net [get_bd_pins zynq_ps/pl_resetn0] [get_bd_pins template_0/pl_resetn]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_pixel1] [get_bd_pins zynq_ps/dp_live_video_in_pixel1]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_hsync] [get_bd_pins zynq_ps/dp_live_video_in_hsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_vsync] [get_bd_pins zynq_ps/dp_live_video_in_vsync]
connect_bd_net [get_bd_pins template_0/dp_live_video_in_de] [get_bd_pins zynq_ps/dp_live_video_in_de]
connect_bd_net [get_bd_pins template_0/clk_aud_out] [get_bd_pins zynq_ps/dp_s_axis_audio_clk]
connect_bd_intf_net [get_bd_intf_pins template_0/dp_audio] [get_bd_intf_pins zynq_ps/S_AXIS_AUDIO]
set sc_ctrl [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ctrl]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ctrl
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ctrl/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_ctrl/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ctrl/aresetn]
connect_bd_intf_net [get_bd_intf_pins zynq_ps/M_AXI_HPM0_LPD] [get_bd_intf_pins sc_ctrl/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ctrl/M00_AXI] [get_bd_intf_pins template_0/s_axi]
set sc_ddram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_ddram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_ddram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_ddram/aclk]
connect_bd_net [get_bd_pins template_0/ddram_clk_out] [get_bd_pins sc_ddram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_ddram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_ddram] [get_bd_intf_pins sc_ddram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_ddram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP0_FPD]
set sc_sdram [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:* sc_sdram]
set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1} CONFIG.NUM_CLKS {2}] $sc_sdram
connect_bd_net [get_bd_pins zynq_ps/pl_clk0] [get_bd_pins sc_sdram/aclk]
connect_bd_net [get_bd_pins template_0/clk_sys_out] [get_bd_pins sc_sdram/aclk1]
connect_bd_net [get_bd_pins rst_ps_100m/peripheral_aresetn] [get_bd_pins sc_sdram/aresetn]
connect_bd_intf_net [get_bd_intf_pins template_0/m_axi_sdram] [get_bd_intf_pins sc_sdram/S00_AXI]
connect_bd_intf_net [get_bd_intf_pins sc_sdram/M00_AXI] [get_bd_intf_pins zynq_ps/S_AXI_HP1_FPD]
assign_bd_address
set ctrl_seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces zynq_ps/Data] -filter {NAME =~ *template_0*}]
if { [llength $ctrl_seg] > 0 } { set_property offset 0x80000000 $ctrl_seg; set_property range 16K $ctrl_seg }
validate_bd_design
save_bd_design
make_wrapper -files [get_files $build_dir/$proj_name.srcs/sources_1/bd/mister_odyssey2_kv260_bd/mister_odyssey2_kv260_bd.bd] -top
add_files -norecurse $build_dir/$proj_name.gen/sources_1/bd/mister_odyssey2_kv260_bd/hdl/mister_odyssey2_kv260_bd_wrapper.v
set_property top mister_odyssey2_kv260_bd_wrapper [current_fileset]
set xdc_clk "$build_dir/core_async_clks.xdc"
set xfh [open $xdc_clk w]
puts $xfh {set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]]}
puts $xfh {set core_clks [get_clocks -quiet -of_objects [get_pins -quiet -hier *u_core_emu*/u_mmcm/CLKOUT*]]}
puts $xfh {if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm/CLKOUT0]] -group $core_clks }}
puts $xfh {if {[llength $core_clks] > 0} { set_clock_groups -asynchronous -group [get_clocks -of_objects [get_pins -hier *u_clk_rst/u_mmcm_dp/CLKOUT0]] -group $core_clks }}
close $xfh
add_files -fileset constrs_1 -norecurse $xdc_clk
launch_runs synth_1 -jobs 4
wait_on_run synth_1
if { [get_property PROGRESS [get_runs synth_1]] != "100%" } { error "synth_1 failed for odyssey2" }
set tmpl_dcp_src "$build_dir/$proj_name.runs/mister_odyssey2_kv260_bd_template_0_0_synth_1/mister_odyssey2_kv260_bd_template_0_0.dcp"
set tmpl_dcp_dst "$build_dir/$proj_name.gen/sources_1/bd/mister_odyssey2_kv260_bd/ip/mister_odyssey2_kv260_bd_template_0_0/mister_odyssey2_kv260_bd_template_0_0.dcp"
if { [file exists $tmpl_dcp_src] && ![file exists $tmpl_dcp_dst] } { file copy -force $tmpl_dcp_src $tmpl_dcp_dst; add_files -norecurse $tmpl_dcp_src }
set_property STEPS.WRITE_BITSTREAM.ARGS.BIN_FILE true [get_runs impl_1]
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if { [get_property PROGRESS [get_runs impl_1]] != "100%" } { error "impl_1 failed for odyssey2" }
open_run impl_1
report_utilization -file $build_dir/utilization_summary.rpt
report_timing_summary -file $build_dir/timing_summary.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "KV260_BUILD_OK odyssey2 WNS=${wns}"
