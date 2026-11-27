cmake_minimum_required(VERSION 3.21)
project(OpenBarnyard VERSION 0.0.1 LANGUAGES C CXX)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Runtime
add_subdirectory(PS2Recomp/ps2xRuntime)

# Generated recompiled code
file(GLOB RECOMP_CPP "${CMAKE_CURRENT_SOURCE_DIR}/output/*.cpp")
add_executable(OpenBarnyard
    ${RECOMP_CPP}
)
target_include_directories(OpenBarnyard PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/output"
    "${CMAKE_CURRENT_SOURCE_DIR}/PS2Recomp/ps2xRuntime/include"
    "${CMAKE_CURRENT_SOURCE_DIR}/PS2Recomp/ps2xRecomp/include"
)
target_link_libraries(OpenBarnyard PRIVATE ps2_runtime)
