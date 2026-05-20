set(DEPENDENT_MP_BIN2HEXEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo "c:/Program Files/Microchip/xc32/v4.60/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo ${CMAKE_CURRENT_LIST_DIR}/../../../../out/Emirror_imx219_lvds_nvd_tm2281/default.elf)
set(DEPENDENT_TARGET_DIREmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo ${CMAKE_CURRENT_LIST_DIR}/../../../../out/Emirror_imx219_lvds_nvd_tm2281)
set(DEPENDENT_BYPRODUCTSEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}/${sourceFileNameEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}/${sourceFileNameEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo} --image ${DEPENDENT_DEPENDENT_TARGET_ELFEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo} --image-generated-c ${sourceFileNameEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}.c --image-generated-h ${sourceFileNameEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}.h --image-copy-mode ${modeEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo} --image-offset ${addressEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo})
add_custom_target(
    dependent_produced_source_artifactEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo 
    DEPENDS ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}/${sourceFileNameEmirror_imx219_lvds_nvd_tm2281_default_KRMn0cZo}.c
    )
