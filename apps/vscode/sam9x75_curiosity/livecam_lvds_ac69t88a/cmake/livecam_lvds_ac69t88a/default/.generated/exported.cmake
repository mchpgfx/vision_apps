set(DEPENDENT_MP_BIN2HEXlivecam_lvds_ac69t88a_default_Dd__GjbB "c:/Program Files/Microchip/xc32/v4.60/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFlivecam_lvds_ac69t88a_default_Dd__GjbB ${CMAKE_CURRENT_LIST_DIR}/../../../../out/livecam_lvds_ac69t88a/default.elf)
set(DEPENDENT_TARGET_DIRlivecam_lvds_ac69t88a_default_Dd__GjbB ${CMAKE_CURRENT_LIST_DIR}/../../../../out/livecam_lvds_ac69t88a)
set(DEPENDENT_BYPRODUCTSlivecam_lvds_ac69t88a_default_Dd__GjbB ${DEPENDENT_TARGET_DIRlivecam_lvds_ac69t88a_default_Dd__GjbB}/${sourceFileNamelivecam_lvds_ac69t88a_default_Dd__GjbB}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIRlivecam_lvds_ac69t88a_default_Dd__GjbB}/${sourceFileNamelivecam_lvds_ac69t88a_default_Dd__GjbB}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXlivecam_lvds_ac69t88a_default_Dd__GjbB} --image ${DEPENDENT_DEPENDENT_TARGET_ELFlivecam_lvds_ac69t88a_default_Dd__GjbB} --image-generated-c ${sourceFileNamelivecam_lvds_ac69t88a_default_Dd__GjbB}.c --image-generated-h ${sourceFileNamelivecam_lvds_ac69t88a_default_Dd__GjbB}.h --image-copy-mode ${modelivecam_lvds_ac69t88a_default_Dd__GjbB} --image-offset ${addresslivecam_lvds_ac69t88a_default_Dd__GjbB} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIRlivecam_lvds_ac69t88a_default_Dd__GjbB}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFlivecam_lvds_ac69t88a_default_Dd__GjbB})
add_custom_target(
    dependent_produced_source_artifactlivecam_lvds_ac69t88a_default_Dd__GjbB 
    DEPENDS ${DEPENDENT_TARGET_DIRlivecam_lvds_ac69t88a_default_Dd__GjbB}/${sourceFileNamelivecam_lvds_ac69t88a_default_Dd__GjbB}.c
    )
