cmake_minimum_required(VERSION 3.24)
project(LessonMath LANGUAGES CXX)
add_library(LessonMath SHARED plugin.cpp)
target_compile_features(LessonMath PRIVATE cxx_std_17)
target_compile_options(LessonMath PRIVATE /utf-8 /W4 /EHsc)
target_include_directories(LessonMath PRIVATE "../include")
set_target_properties(LessonMath PROPERTIES
    MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
