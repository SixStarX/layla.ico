cmake_minimum_required(VERSION 3.10)
project(RedOSINT VERSION 1.0.0 LANGUAGES CXX)

# C++ Standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Compiler flags
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -Wpedantic")
set(CMAKE_CXX_FLAGS_DEBUG "-g -O0")
set(CMAKE_CXX_FLAGS_RELEASE "-O3 -DNDEBUG")

# Include directories
include_directories(${PROJECT_SOURCE_DIR}/include)

# Find required packages
find_package(CURL REQUIRED)
find_package(Threads REQUIRED)

# Source files
set(SOURCES
    src/main.cpp
    src/security_toolkit.cpp
    src/osint_module.cpp
    src/network_scanner.cpp
    src/vulnerability_scanner.cpp
    src/report_generator.cpp
)

# Create executable
add_executable(red-osint ${SOURCES})

# Link libraries
target_link_libraries(red-osint
    CURL::libcurl
    Threads::Threads
)

# Installation
install(TARGETS red-osint DESTINATION bin)
install(DIRECTORY config/ DESTINATION etc/red-osint)
install(FILES README.md LICENSE DESTINATION share/doc/red-osint)

# CPack configuration for package generation
set(CPACK_PACKAGE_NAME "Red-OSINT")
set(CPACK_PACKAGE_VERSION ${PROJECT_VERSION})
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Professional Security Assessment Framework")
set(CPACK_PACKAGE_VENDOR "Red-OSINT Project")
set(CPACK_PACKAGE_CONTACT "security@red-osint.local")
set(CPACK_DEBIAN_PACKAGE_DEPENDS "libcurl4, libssl3")
set(CPACK_RPM_PACKAGE_REQUIRES "libcurl, openssl-libs")

include(CPack)
