cmake_minimum_required(VERSION 3.10)
#导入cmake配置文件
include(mips-linux-setup.cmake)
#工程创建
project(linux_pos_app)

#配置输出目录
set(OUTPUT_DIR ${CMAKE_SOURCE_DIR}/release)

# 递归搜索匹配源码目录和其子目录下的.cpp文件
FILE(GLOB_RECURSE SRCS ${CMAKE_CURRENT_SOURCE_DIR}/src/*.cpp ${CMAKE_CURRENT_SOURCE_DIR}/src/*.c)

# 头文件目录
include_directories(
    ${CMAKE_CURRENT_SOURCE_DIR}/inc
    ${CMAKE_CURRENT_SOURCE_DIR}/inc/dspread
    ${CMAKE_CURRENT_SOURCE_DIR}/inc/openssl
    ${CMAKE_CURRENT_SOURCE_DIR}/src
    ${CMAKE_CURRENT_SOURCE_DIR}/src/image
    ${CMAKE_CURRENT_SOURCE_DIR}/src/custom_app
    ${CMAKE_CURRENT_SOURCE_DIR}/src/custom_app/battery
    ${CMAKE_CURRENT_SOURCE_DIR}/src/custom_app/http
    ${CMAKE_CURRENT_SOURCE_DIR}/src/custom_app/ota
    ${CMAKE_CURRENT_SOURCE_DIR}/src/custom_app/util
    ${CMAKE_CURRENT_SOURCE_DIR}/src/custom_app/setting
    ${CMAKE_CURRENT_SOURCE_DIR}/src/custom_app/trans
    ${CMAKE_CURRENT_SOURCE_DIR}/src/common_api
    ${CMAKE_CURRENT_SOURCE_DIR}/src/common_api/base64
    ${CMAKE_CURRENT_SOURCE_DIR}/src/common_api/iso8583
    ${CMAKE_CURRENT_SOURCE_DIR}/src/common_api/network
    ${CMAKE_CURRENT_SOURCE_DIR}/src/common_api/pedtest
    ${CMAKE_CURRENT_SOURCE_DIR}/src/project
    ${CMAKE_CURRENT_SOURCE_DIR}/src/lvgl
)

# 链接库目录
link_directories(
    ${CMAKE_CURRENT_SOURCE_DIR}/lib
    ${CMAKE_CURRENT_SOURCE_DIR}/lib_pub
)

#将生成的lib 可执行文件放在各自目录
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${OUTPUT_DIR}/bin)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${OUTPUT_DIR}/lib)

#添加可执行目标
add_executable( ${PROJECT_NAME} ${SRCS})

if(CMAKE_STRIP)
    add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
        COMMAND "${CMAKE_STRIP}" "$<TARGET_FILE:${PROJECT_NAME}>"
        VERBATIM
    )
else()
    message(WARNING "strip tool not found; ${PROJECT_NAME} will not be stripped")
endif()


#链接动态库
# target_link_libraries(${PROJECT_NAME} PUBLIC binder log pos_sdk pthread dl iconv crypto ssl sqlite3 pos_devapi posmui mxml rt xutilmate APHLang freetype Common qUICS UICS)
target_link_libraries(${PROJECT_NAME} PUBLIC binder log pos_sdk pthread dl iconv crypto ssl sqlite3 pos_devapi posmui mxml rt xutilmate freetype APHLang MQTT get_xml z kernel emvl2 entrypoint amex bancomat dpas jcb paypass paywave pure quics rupay mir interac SDK m)