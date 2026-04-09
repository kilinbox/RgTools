FILE(GLOB RgTools_Sources RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}"
  "*.c"
  "*.h"
  "include/*.h"
  "include/avs/*.h"
)

FILE(GLOB RgTools_CppSources RELATIVE "${CMAKE_CURRENT_SOURCE_DIR}" "*.cpp")
if(NOT ENABLE_INTEL_SIMD)
  # ARM64など非Intel環境ではAVX2実装ファイルを除外
  list(FILTER RgTools_CppSources EXCLUDE REGEX ".*_avx2\\.cpp$")
endif()
list(APPEND RgTools_Sources ${RgTools_CppSources})

IF( MSVC OR MINGW )
    # Export definitions in general are not needed on x64 and only cause warnings,
    # unfortunately we still must need a .def file for some COM functions.
    # NO C interface for this plugin
    # if(CMAKE_SIZEOF_VOID_P EQUAL 8)
    #  LIST(APPEND RgTools_Sources "RgTools64.def")
    # else()
    #  LIST(APPEND RgTools_Sources "RgTools.def")
    # endif() 
ENDIF()

IF( MSVC_IDE )
    # Ninja, unfortunately, seems to have some issues with using rc.exe
    LIST(APPEND RgTools_Sources "RgTools.rc")
ENDIF()
