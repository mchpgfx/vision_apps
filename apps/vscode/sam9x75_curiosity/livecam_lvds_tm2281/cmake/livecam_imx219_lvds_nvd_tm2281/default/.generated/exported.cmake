set(DEPENDENT_MP_BIN2HEXlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1 "c:/Program Files/Microchip/xc32/v4.60/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1 ${CMAKE_CURRENT_LIST_DIR}/../../../../out/livecam_imx219_lvds_nvd_tm2281/default.elf)
set(DEPENDENT_TARGET_DIRlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1 ${CMAKE_CURRENT_LIST_DIR}/../../../../out/livecam_imx219_lvds_nvd_tm2281)
set(DEPENDENT_BYPRODUCTSlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1 ${DEPENDENT_TARGET_DIRlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}/${sourceFileNamelivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIRlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}/${sourceFileNamelivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1} --image ${DEPENDENT_DEPENDENT_TARGET_ELFlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1} --image-generated-c ${sourceFileNamelivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}.c --image-generated-h ${sourceFileNamelivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}.h --image-copy-mode ${modelivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1} --image-offset ${addresslivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIRlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1})
add_custom_target(
    dependent_produced_source_artifactlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1 
    DEPENDS ${DEPENDENT_TARGET_DIRlivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}/${sourceFileNamelivecam_imx219_lvds_nvd_tm2281_default_pSg41Fx1}.c
    )
