include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(livecam_imx219_lvds_nvd_tm2281_default_library_list )

# Handle files with suffix s, for group default-XC32
if(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assemble)
add_library(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assemble OBJECT ${livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assemble})
    livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assemble_rule(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assemble)
    list(APPEND livecam_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assemble>")

endif()

# Handle files with suffix S, for group default-XC32
if(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assembleWithPreprocess)
add_library(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess OBJECT ${livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_assembleWithPreprocess})
    livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess_rule(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess)
    list(APPEND livecam_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:livecam_imx219_lvds_nvd_tm2281_default_default_XC32_assembleWithPreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile)
add_library(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile OBJECT ${livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile})
    livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile_rule(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile)
    list(APPEND livecam_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile>")

endif()

# Handle files with suffix cpp, for group default-XC32
if(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile_cpp)
add_library(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp OBJECT ${livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_compile_cpp})
    livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp_rule(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp)
    list(APPEND livecam_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:livecam_imx219_lvds_nvd_tm2281_default_default_XC32_compile_cpp>")

endif()

# Handle files with suffix [cC], for group default-XC32
if(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_dependentObject)
add_library(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject OBJECT ${livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_dependentObject})
    livecam_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject_rule(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject)
    list(APPEND livecam_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:livecam_imx219_lvds_nvd_tm2281_default_default_XC32_dependentObject>")

endif()

# Handle files with suffix elf, for group default-XC32
if(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_bin2hex)
add_library(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex OBJECT ${livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_bin2hex})
    livecam_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex_rule(livecam_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex)
    list(APPEND livecam_imx219_lvds_nvd_tm2281_default_library_list "$<TARGET_OBJECTS:livecam_imx219_lvds_nvd_tm2281_default_default_XC32_bin2hex>")

endif()


# Main target for this project
add_executable(livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1 ${livecam_imx219_lvds_nvd_tm2281_default_library_list})

if(NOT CMAKE_HOST_WIN32)
    set_target_properties(livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1 PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${livecam_imx219_lvds_nvd_tm2281_default_output_dir}")
endif()
set_target_properties(livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1 PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf")
target_link_libraries(livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1 PRIVATE ${livecam_imx219_lvds_nvd_tm2281_default_default_XC32_FILE_TYPE_link})

# Add the link options from the rule file.
livecam_imx219_lvds_nvd_tm2281_default_link_rule( livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1)

# Call bin2hex function from the rule file
livecam_imx219_lvds_nvd_tm2281_default_bin2hex_rule(livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1)
if(CMAKE_HOST_WIN32)
    add_custom_command(
        TARGET livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1
        POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E make_directory ${livecam_imx219_lvds_nvd_tm2281_default_output_dir}
        COMMAND ${CMAKE_COMMAND} -E copy $<TARGET_FILE:livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1> ${livecam_imx219_lvds_nvd_tm2281_default_output_dir}/${livecam_imx219_lvds_nvd_tm2281_default_original_image_name}
        BYPRODUCTS ${livecam_imx219_lvds_nvd_tm2281_default_output_dir}/${livecam_imx219_lvds_nvd_tm2281_default_original_image_name}
        COMMENT "Copying elf to out location")
    set_property(
        TARGET livecam_imx219_lvds_nvd_tm2281_default_image_pSg41Fx1
        APPEND PROPERTY ADDITIONAL_CLEAN_FILES
        ${livecam_imx219_lvds_nvd_tm2281_default_output_dir}/${livecam_imx219_lvds_nvd_tm2281_default_original_image_name})
endif()

# The following step will be performed after each build if final image is rebuilt
add_custom_command(TARGET livecam_imx219_lvds_nvd_tm2281_default_Bin2Hex POST_BUILD
    COMMAND ${MP_CC_DIR}/xc32-objcopy -O binary \"out\\livecam_imx219_lvds_nvd_tm2281\"/default.elf \"out\\livecam_imx219_lvds_nvd_tm2281\"/harmony.bin
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/../../../..)
