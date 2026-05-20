set(DEPENDENT_MP_BIN2HEXEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA "c:/Program Files/Microchip/xc32/v4.60/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA ${CMAKE_CURRENT_LIST_DIR}/../../../../out/Emirror_imx219_lvds_ac69t88a/default.elf)
set(DEPENDENT_TARGET_DIREmirror_imx219_lvds_ac69t88a_default_3XY0jEMA ${CMAKE_CURRENT_LIST_DIR}/../../../../out/Emirror_imx219_lvds_ac69t88a)
set(DEPENDENT_BYPRODUCTSEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}/${sourceFileNameEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}/${sourceFileNameEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA} --image ${DEPENDENT_DEPENDENT_TARGET_ELFEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA} --image-generated-c ${sourceFileNameEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}.c --image-generated-h ${sourceFileNameEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}.h --image-copy-mode ${modeEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA} --image-offset ${addressEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA})
add_custom_target(
    dependent_produced_source_artifactEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA 
    DEPENDS ${DEPENDENT_TARGET_DIREmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}/${sourceFileNameEmirror_imx219_lvds_ac69t88a_default_3XY0jEMA}.c
    )
