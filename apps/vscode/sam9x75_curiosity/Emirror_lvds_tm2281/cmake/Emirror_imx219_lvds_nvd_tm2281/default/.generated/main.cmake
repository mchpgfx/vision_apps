include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(Emirror_imx219_lvds_nvd_tm2281_default_library_list )

# Handle files with suffix s, for group default-XC32
if(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assemble)
add_library(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assemble OBJECT ${Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assemble})
    Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assemble_rule(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assemble)
    list(APPEND Emirror_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assemble>")

endif()

# Handle files with suffix S, for group default-XC32
if(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assembleWithPreprocess)
add_library(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess OBJECT ${Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assembleWithPreprocess})
    Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess_rule(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess)
    list(APPEND Emirror_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile)
add_library(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile OBJECT ${Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile})
    Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile_rule(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile)
    list(APPEND Emirror_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile>")

endif()

# Handle files with suffix cpp, for group default-XC32
if(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile_cpp)
add_library(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp OBJECT ${Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile_cpp})
    Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp_rule(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp)
    list(APPEND Emirror_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_dependentObject)
add_library(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject OBJECT ${Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_dependentObject})
    Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject_rule(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject)
    list(APPEND Emirror_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject>")

endif()

# Handle files with suffix elf, for group default-XC32
if(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_bin2hex)
add_library(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex OBJECT ${Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_bin2hex})
    Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex_rule(Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex)
    list(APPEND Emirror_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex>")

endif()


# Main target for this project
add_executable(Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo ${Emirror_imx219_lvds_nvd_tm2281_default_library_list})

if(NOT CMAKE_HOST_WIN32)
    set_target_properties(Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${Emirror_imx219_lvds_nvd_tm2281_default_output_dir}")
endif()
set_target_properties(Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf")
target_link_libraries(Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo PRIVATE ${Emirror_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_link})

# Add the link options from the rule file.
Emirror_imx219_lvds_nvd_tm2281_default_link_rule( Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo)

# Call bin2hex function from the rule file
Emirror_imx219_lvds_nvd_tm2281_default_bin2hex_rule(Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo)
if(CMAKE_HOST_WIN32)
    add_custom_command(
        TARGET Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo
        POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E make_directory ${Emirror_imx219_lvds_nvd_tm2281_default_output_dir}
        COMMAND ${CMAKE_COMMAND} -E copy $<TARGET_FILE:Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo> ${Emirror_imx219_lvds_nvd_tm2281_default_output_dir}/${Emirror_imx219_lvds_nvd_tm2281_default_original_image_name}
        BYPRODUCTS ${Emirror_imx219_lvds_nvd_tm2281_default_output_dir}/${Emirror_imx219_lvds_nvd_tm2281_default_original_image_name}
        COMMENT "Copying elf to out location")
    set_property(
        TARGET Emirror_imx219_lvds_nvd_tm2281_default_image_KRMn0cZo
        APPEND PROPERTY ADDITIONAL_CLEAN_FILES
        ${Emirror_imx219_lvds_nvd_tm2281_default_output_dir}/${Emirror_imx219_lvds_nvd_tm2281_default_original_image_name})
endif()

# The following step will be performed after each build if final image is rebuilt
add_custom_command(TARGET Emirror_imx219_lvds_nvd_tm2281_default_Bin2Hex POST_BUILD
    COMMAND ${MP_CC_DIR}/xc32-objcopy -O binary \"out\\Emirror_imx219_lvds_nvd_tm2281\"/default.elf \"out\\Emirror_imx219_lvds_nvd_tm2281\"/harmony.bin
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/../../../..)
