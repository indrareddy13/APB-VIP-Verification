verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec \
           "/home1/BPRN11/IRUdumula/VLSI_RN/Projects/APB_VIP_Verification/sim/simv" \
           -args \
           "-a vcs.log -cm_dir ./mem_cov3 +ntb_random_seed_automatic +UVM_TESTNAME=multiple_test"
debImport "-dbdir" \
          "/home1/BPRN11/IRUdumula/VLSI_RN/Projects/APB_VIP_Verification/sim/simv.daidir"
debLoadSimResult \
           /home1/BPRN11/IRUdumula/VLSI_RN/Projects/APB_VIP_Verification/sim/wave3.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiWindowWorkMode -win $_Verdi_1 -interactiveDebug
srcHBSelect "top.vif" -win $_nTrace1
srcSetScope "top.vif" -delim "." -win $_nTrace1
srcHBSelect "top.vif" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.vif.presetn"
srcSignalViewSelectAll -curPage
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
srcSignalView -off
verdiDockWidgetMaximize -dock windowDock_nWave_2
verdiSetActWin -win $_nWave2
wvZoomAll -win $_nWave2
debExit
