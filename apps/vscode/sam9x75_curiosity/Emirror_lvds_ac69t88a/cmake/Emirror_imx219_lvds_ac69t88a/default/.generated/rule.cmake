# The following functions contains all the flags passed to the different build stages.

set(PACK_REPO_PATH "C:/Users/c17018/.mchp_packs" CACHE PATH "Path to the root of a pack repository.")

function(Emirror_imx219_lvds_ac69t88a_default_default_XC32_assemble_rule target)
    set(options
        "-g"
        "${ASSEMBLER_PRE}"
        "-mprocessor=SAM9X75D2G"
        "-Wa,--defsym=__MPLAB_BUILD=1${MP_EXTRA_AS_POST}"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAM9X7_DFP/1.13.225")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
endfunction()
function(Emirror_imx219_lvds_ac69t88a_default_default_XC32_assembleWithPreprocess_rule target)
    set(options
        "-x"
        "assembler-with-cpp"
        "-g"
        "${MP_EXTRA_AS_PRE}"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAM9X7_DFP/1.13.225"
        "-mprocessor=SAM9X75D2G"
        "-Wa,--defsym=__MPLAB_BUILD=1${MP_EXTRA_AS_POST}")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
endfunction()
function(Emirror_imx219_lvds_ac69t88a_default_default_XC32_compile_rule target)
    set(options
        "-g"
        "${CC_PRE}"
        "-x"
        "c"
        "-c"
        "-mprocessor=SAM9X75D2G"
        "-ffunction-sections"
        "-fdata-sections"
        "-O1"
        "-marm"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAM9X7_DFP/1.13.225")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
    target_include_directories(${target}
        PRIVATE "My_MCC_Config/mcc"
        PRIVATE "My_MCC_Config/src"
        PRIVATE "My_MCC_Config/src/config/default"
        PRIVATE "My_MCC_Config/src/packs/SAM9X75D2G_DFP"
        PRIVATE "emirror_imx219_lvds_ac69t88a/mcc"
        PRIVATE "emirror_imx219_lvds_ac69t88a/src"
        PRIVATE "emirror_imx219_lvds_ac69t88a/src/config/default"
        PRIVATE "emirror_imx219_lvds_ac69t88a/src/packs/SAM9X75D2G_DFP"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/mcc"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/src"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/src/config/default"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/src/packs/SAM9X75D2G_DFP")
endfunction()
function(Emirror_imx219_lvds_ac69t88a_default_default_XC32_compile_cpp_rule target)
    set(options
        "-g"
        "${CC_PRE}"
        "-mprocessor=SAM9X75D2G"
        "-frtti"
        "-fexceptions"
        "-fno-check-new"
        "-fenforce-eh-specs"
        "-ffunction-sections"
        "-O1"
        "-fno-common"
        "-marm"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAM9X7_DFP/1.13.225")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
    target_include_directories(${target}
        PRIVATE "My_MCC_Config/mcc"
        PRIVATE "My_MCC_Config/src"
        PRIVATE "My_MCC_Config/src/config/default"
        PRIVATE "My_MCC_Config/src/packs/SAM9X75D2G_DFP"
        PRIVATE "emirror_imx219_lvds_ac69t88a/mcc"
        PRIVATE "emirror_imx219_lvds_ac69t88a/src"
        PRIVATE "emirror_imx219_lvds_ac69t88a/src/config/default"
        PRIVATE "emirror_imx219_lvds_ac69t88a/src/packs/SAM9X75D2G_DFP"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/mcc"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/src"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/src/config/default"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../../../emirror_lvds_ac69t88a/src/packs/SAM9X75D2G_DFP")
endfunction()
function(Emirror_imx219_lvds_ac69t88a_default_dependentObject_rule target)
    set(options
        "-mprocessor=SAM9X75D2G"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAM9X7_DFP/1.13.225")
    list(REMOVE_ITEM options "")
    target_compile_options(${target} PRIVATE "${options}")
endfunction()
function(Emirror_imx219_lvds_ac69t88a_default_link_rule target)
    set(options
        "-g"
        "${MP_EXTRA_LD_PRE}"
        "-mprocessor=SAM9X75D2G"
        "-mno-device-startup-code"
        "-Wl,--defsym=__MPLAB_BUILD=1${MP_EXTRA_LD_POST},--script=${Emirror_imx219_lvds_ac69t88a_default_LINKER_SCRIPT},--defsym=_min_heap_size=512,--gc-sections,-Map=mem.map,--report-mem,--memorysummary,memoryfile.xml"
        "-mdfp=${PACK_REPO_PATH}/Microchip/SAM9X7_DFP/1.13.225")
    list(REMOVE_ITEM options "")
    target_link_options(${target} PRIVATE "${options}")
    target_compile_definitions(${target} PRIVATE "XPRJ_default=default")
endfunction()
function(Emirror_imx219_lvds_ac69t88a_default_bin2hex_rule target)
    add_custom_target(
        Emirror_imx219_lvds_ac69t88a_default_Bin2Hex ALL
        COMMAND ${MP_BIN2HEX} ${Emirror_imx219_lvds_ac69t88a_default_image_name}
        WORKING_DIRECTORY ${Emirror_imx219_lvds_ac69t88a_default_output_dir}
        BYPRODUCTS "${Emirror_imx219_lvds_ac69t88a_default_output_dir}/${Emirror_imx219_lvds_ac69t88a_default_image_base_name}.hex"
        COMMENT "Convert build file to .hex")
    add_dependencies(Emirror_imx219_lvds_ac69t88a_default_Bin2Hex ${target})
endfunction()
