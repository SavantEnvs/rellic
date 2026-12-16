# Fuzz/test build driver for rellic (additive; upstream's root CMakeLists also builds rellic-xref
# and rellic-repl, which need cpp-httplib and a network FetchContent of linenoise; neither is
# needed to reach the library, so this project builds lib/ + rellic-decomp + the harnesses only).
cmake_minimum_required(VERSION 3.21)
project(rellic C CXX)

get_filename_component(RELLIC_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/.." ABSOLUTE)
# lib/CMakeLists.txt resolves headers and the git watcher against PROJECT_SOURCE_DIR.
set(PROJECT_SOURCE_DIR "${RELLIC_ROOT}")
set(rellic_SOURCE_DIR "${RELLIC_ROOT}")
set(RELLIC_SOURCE_DIR "${RELLIC_ROOT}")
set(RELLIC_ENABLE_INSTALL OFF)
option(RELLIC_FUZZ "Build the libFuzzer harnesses" ON)
set(RELLIC_FUZZ_ENGINE "" CACHE STRING "Link flags of the fuzzing engine")
set(RELLIC_STANDALONE_OBJ "" CACHE FILEPATH "Run-once driver object")
set(RELLIC_LSAN_OFF_OBJ "" CACHE FILEPATH "lsan_off object")

set(CMAKE_CXX_EXTENSIONS OFF)
include(GNUInstallDirs)

add_library(rellic_cxx_settings INTERFACE)
target_compile_features(rellic_cxx_settings INTERFACE cxx_std_17)

find_package(gflags CONFIG REQUIRED)
if(NOT TARGET gflags::gflags)  # Debian's gflags config exports the target as plain `gflags`
  add_library(gflags::gflags INTERFACE IMPORTED)
  set_target_properties(gflags::gflags PROPERTIES INTERFACE_LINK_LIBRARIES gflags)
endif()
find_package(glog CONFIG REQUIRED)
# Debian's libz3-dev ships no Z3Config.cmake; define the z3::libz3 target lib/ links against.
find_package(Z3 4.8 CONFIG QUIET)
if(NOT TARGET z3::libz3)
  find_path(Z3_INCLUDE_DIR z3++.h REQUIRED)
  find_library(Z3_LIBRARY z3 REQUIRED)
  add_library(z3::libz3 UNKNOWN IMPORTED)
  set_target_properties(z3::libz3 PROPERTIES IMPORTED_LOCATION "${Z3_LIBRARY}"
    INTERFACE_INCLUDE_DIRECTORIES "${Z3_INCLUDE_DIR}")
endif()
find_package(LLVM CONFIG REQUIRED)
llvm_map_components_to_libnames(llvm_libs support core irreader bitreader bitwriter)
# Debian's Clang libraries link the LLVM shared library; linking the static LLVM components too
# registers every cl::opt twice ("inconsistency in registered CommandLine options"), so use the
# dylib when the distro built LLVM that way.
if(LLVM_LINK_LLVM_DYLIB)
  set(llvm_libs LLVM)
endif()
find_package(Clang CONFIG REQUIRED)
message(STATUS "LLVM ${LLVM_PACKAGE_VERSION} from ${LLVM_DIR}")
# Distro LLVM/Clang configs carry no include dirs on their imported targets (cxx-common's do).
include_directories(SYSTEM ${LLVM_INCLUDE_DIRS} ${CLANG_INCLUDE_DIRS})
separate_arguments(llvm_defs NATIVE_COMMAND "${LLVM_DEFINITIONS}")
add_definitions(${llvm_defs})

add_subdirectory("${RELLIC_ROOT}/lib" lib)

add_executable(rellic-decomp "${RELLIC_ROOT}/tools/decomp/Decomp.cpp")
target_link_libraries(rellic-decomp PRIVATE rellic_cxx_settings rellic gflags::gflags)

option(RELLIC_AFL "Build the AFL file-input driver (configure with CC/CXX=afl-clang-fast(++))" OFF)
if(RELLIC_FUZZ)
  add_executable(fuzz_headergen harnesses/fuzz_headergen.cpp ${RELLIC_LSAN_OFF_OBJ})
  target_link_libraries(fuzz_headergen PRIVATE rellic_cxx_settings rellic)
  target_link_options(fuzz_headergen PRIVATE ${RELLIC_FUZZ_ENGINE})
  add_executable(fuzz_headergen-standalone harnesses/fuzz_headergen.cpp ${RELLIC_STANDALONE_OBJ} ${RELLIC_LSAN_OFF_OBJ})
  target_link_libraries(fuzz_headergen-standalone PRIVATE rellic_cxx_settings rellic)
endif()
if(RELLIC_AFL)
  add_executable(afl_decomp harnesses/afl_decomp.cpp ${RELLIC_LSAN_OFF_OBJ})
  target_link_libraries(afl_decomp PRIVATE rellic_cxx_settings rellic)
endif()
